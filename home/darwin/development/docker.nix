/**
  Start Colima during work Mac activation and configure Docker to use the
  Amazon ECR credential helper.

  Docker resolves registry credential helpers on the host. Podman's remote
  service would instead look for them inside its VM.
*/
{ pkgs, lib, ... }:
{
  home.packages = [
    pkgs.colima
    pkgs.docker
    pkgs.docker-credential-helpers
  ];

  home.activation = {
    colima = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      # home-manager's activation PATH has no /usr/bin, so colima cannot find
      # the ssh-keygen it shells out to for the VM keypair (same issue podman
      # machine hits in podman.nix) or sw_vers, which it uses to pick a VM
      # driver. ssh-keygen comes from nixpkgs; sw_vers is Apple's own binary,
      # so /usr/bin is appended as a fallback rather than pulled in first.
      export PATH="${
        lib.makeBinPath [
          pkgs.colima
          pkgs.docker
          pkgs.openssh
        ]
      }:$PATH:/usr/bin"
      if ! colima status &>/dev/null; then
        # On a truly fresh VM, colima adds the user to the guest's docker
        # group, then checks `docker info` works without sudo; if the still
        # -open SSH session hasn't picked up the new group membership yet,
        # colima tries to restart the guest to refresh it, but that restart
        # path runs against an uninitialized VM handle and dies with
        # `cannot restart, VM not previously started`. By the second
        # attempt the VM already exists and the group membership is
        # already live, so it starts clean.
        run colima start || run colima start
      fi
    '';

    dockerEcrAuth = lib.hm.dag.entryAfter [ "colima" ] ''
      registriesFile="$HOME/.reggora/ecr-registries"
      authFile="$HOME/.docker/config.json"
      if [[ -f "$registriesFile" ]]; then
        run mkdir -p "$(dirname "$authFile")"
        [[ -f "$authFile" ]] || echo '{}' > "$authFile"
        while IFS= read -r registry; do
          [[ -z "$registry" ]] && continue
          tmp="$authFile.ecr-tmp"
          ${pkgs.jq}/bin/jq --arg registry "$registry" \
            '.credHelpers[$registry] = "ecr-login"' \
            "$authFile" > "$tmp" && mv "$tmp" "$authFile"
        done < "$registriesFile"
      fi
    '';
  };
}
