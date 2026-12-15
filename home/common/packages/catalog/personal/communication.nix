/**
  Include Posting everywhere, Signal on personal machines and Slack on macOS.
  Linux selects its Slack client separately.
*/
{
  pkgs,
  lib,
  isDarwin,
  forWork,
  ...
}:
with pkgs;
lib.flatten [
  posting
  (lib.optionals (!forWork) [ signal-desktop ])
  (lib.optionals isDarwin [ slack ])
]
