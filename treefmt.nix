/**
  Format and lint Nix sources with nixfmt, deadnix and statix. `nix fmt`
  applies fixes; `nix flake check` verifies the tree. Generated hardware
  modules retain their original argument lists.

  Configure disabled Statix lints here. The generated `--config` takes
  precedence over a repository-level `statix.toml`.
*/
_: {
  projectRootFile = "flake.nix";

  programs.nixfmt.enable = true;
  programs.deadnix.enable = true;

  programs.statix = {
    enable = true;
    disabled-lints = [ ];
  };

  settings.formatter.deadnix.excludes = [ "hosts/**/hardware-configuration.nix" ];

  settings.global.excludes = [
    "*.md"
    ".gitignore"
    "flake.lock"
    "home/common/assets/*"
  ];
}
