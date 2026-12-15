/**
  Restrict execution of `sudo` to wheel members. The host role sets the
  password requirement independently.
*/
_: {
  security.sudo.execWheelOnly = true;
}
