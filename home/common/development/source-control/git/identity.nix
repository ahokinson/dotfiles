/**
  Install a sample work identity. Copy it to `~/.gitconfig-work` and supply
  the actual name and email locally.
*/
_: {
  home.file.".gitconfig-work.example".text = ''
    # Work Git identity.
    # Copy to ~/.gitconfig-work and fill in real values.
    # Auto-applied via includeIf in ~/.gitconfig: repo-wide on the work Mac,
    # under ~/.local/src/ elsewhere.
    # Never commit ~/.gitconfig-work.
    [user]
    	name = <work name>
    	email = <work email>
  '';
}
