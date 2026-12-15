/**
  Disable swayidle so the session does not automatically lock, blank or
  suspend while LifeSaver is running.
*/
{
  services.swayidle = {
    enable = false;
  };
}
