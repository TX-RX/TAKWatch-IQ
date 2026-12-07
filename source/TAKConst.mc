using Toybox.System;

class TAKConst  {
  
  // Mapping of CoT types to drawables
  static var icon = {
    "a-f-G" => Rez.Drawables.friendly,
    "a-n-G" => Rez.Drawables.neutral,
    "a-h-G" => Rez.Drawables.target,
    "a-u-G" => Rez.Drawables.unknown,
    "b-m-p-s-p-i" => Rez.Drawables.redx,
    "a-f-G-U-C" => Rez.Drawables.team,
    "a-f-G-U" => Rez.Drawables.team,
    "a-f-G-E-V-C" => Rez.Drawables.team
    };

  // Fallback for the other atom types ("a-<affiliation>-..."), keyed by affiliation
  static var affiliationIcon = {
    "a-f" => Rez.Drawables.friendly,
    "a-a" => Rez.Drawables.friendly,
    "a-n" => Rez.Drawables.neutral,
    "a-h" => Rez.Drawables.target,
    "a-s" => Rez.Drawables.target,
    "a-j" => Rez.Drawables.target,
    "a-k" => Rez.Drawables.target,
    "a-u" => Rez.Drawables.unknown,
    "a-p" => Rez.Drawables.unknown,
    "a-o" => Rez.Drawables.unknown
    };

  // Returns the drawable for a CoT type, or null if the type is not supported
  static function iconFor(type) {
    if (icon.hasKey(type)) {
      return icon.get(type);
    }
    if (type.length() >= 3) {
      return affiliationIcon.get(type.substring(0, 3));
    }
    return null;
  }

}