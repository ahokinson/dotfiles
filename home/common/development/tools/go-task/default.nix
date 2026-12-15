/**
  Install Task and generate the user's global YAML defaults for task execution
  and watch mode.
*/
{ pkgs, lib, ... }:
let
  config = lib.generators.toYAML { } {
    version = "3";

    settings = {
      parallel = false;
      color = true;
      silent = false;
      verbose = false;
      force_color = false;
      interval = 5000;
    };

    vars.GREETING = "Hello from Task!";

    env = {
      GO111MODULE = "on";
      CGO_ENABLED = "1";
    };

    dotenv = [
      ".env"
      ".env.local"
    ];

    output = "prefixed";

    dir = ".";
  };
in
{
  home.packages = [ pkgs.go-task ];
  xdg.configFile."task/taskfile.yml".text = config;
  home.file.".taskfile.yml".text = config;
}
