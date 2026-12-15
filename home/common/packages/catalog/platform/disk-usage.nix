/**
  Select GrandPerspective on macOS and Baobab on Linux for graphical disk
  usage inspection.
*/
{
  pkgs,
  isDarwin,
  ...
}:
with pkgs;
if isDarwin then [ grandperspective ] else [ baobab ]
