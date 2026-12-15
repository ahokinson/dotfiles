/**
  Start the user's SSH agent and expose `SSH_AUTH_SOCK`. Add keys manually
  after login.
*/
_: {
  services.ssh-agent.enable = true;
}
