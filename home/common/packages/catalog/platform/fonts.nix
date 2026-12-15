/**
  Return the shared font packages on Linux and an empty list on macOS, where
  the system installs them.
*/
{
  isDarwin,
  sharedFonts,
  ...
}:
if isDarwin then [ ] else sharedFonts.packages
