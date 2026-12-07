import Toybox.Lang;
import Toybox.PersistedContent;
import Toybox.Position;
import Toybox.Test;
import Toybox.WatchUi;

// Unit tests, compiled only with the --unit-test option

(:test)
function testIconForKnownAndOtherTypes(logger as Logger) as Boolean {
    return TAKConst.iconFor("a-f-G") == Rez.Drawables.friendly
        && TAKConst.iconFor("a-f-G-U-C") == Rez.Drawables.team
        && TAKConst.iconFor("a-f-G-U-C-I") == Rez.Drawables.friendly
        && TAKConst.iconFor("a-h-G-U-C-I") == Rez.Drawables.target
        && TAKConst.iconFor("b-m-p-s-p-i") == Rez.Drawables.redx
        && TAKConst.iconFor("b-t-f") == null
        && TAKConst.iconFor("a") == null;
}

(:test)
function testRemovingLastMarker(logger as Logger) as Boolean {
    var view = new TAKMapView();
    view.addMarker(["marker", "uid1", "52.0", "21.0", "One", "a-f-G"]);
    view.vectorTarget = "uid1";
    view.distance = "10 m";
    view.removeMarker("uid1");
    return view.markers.size() == 0 && view.vectorTarget == null && view.distance == null;
}

(:test)
function testRouteReplacesVector(logger as Logger) as Boolean {
    var view = new TAKMapView();
    view.vectorTarget = "uid1";
    view.distance = "10 m";
    view.drawRoute(["route", "name", "52.0;21.0", "52.1;21.1"]);
    return view.vectorTarget == null && view.distance == null;
}

(:test)
function testSaveMarkerAsWaypoint(logger as Logger) as Boolean {
    var location = new Position.Location({:latitude => 52.0, :longitude => 21.0, :format => :degrees});
    PersistedContent.saveWaypoint(location, {:name => "TAK test"});
    return true;
}
