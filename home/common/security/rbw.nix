/**
  Enable the Bitwarden CLI without embedding an account in the flake. Set the
  email and pinentry locally with `rbw config set email <addr>` and `rbw
  config set pinentry <path>`.
*/
_: {
  programs.rbw.enable = true;
}
