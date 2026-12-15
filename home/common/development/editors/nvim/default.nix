/**
  Install Neovim with pinned configuration and Tree-sitter parsers. Activation
  migrates the old directory symlink and resets the writable `lazy-lock.json`
  to the version in the Neovim input.

  Keep the parser and language server lists aligned with the Neovim input's
  `treesitter.lua` and `lspconfig.lua`. Install binaries via Nix because Mason
  downloads may require a conventional Linux loader or lack an ARM build.
*/
{
  config,
  inputs,
  pkgs,
  lib,
  ...
}:
let
  treesitterParserNames = [
    "bash"
    "c"
    "diff"
    "go"
    "html"
    "javascript"
    "jsdoc"
    "json"
    "lua"
    "luadoc"
    "luap"
    "markdown"
    "markdown_inline"
    "python"
    "query"
    "regex"
    "rust"
    "toml"
    "tsx"
    "typescript"
    "vim"
    "vimdoc"
    "yaml"
    "zig"
  ];
  nvimTreesitterParsers = pkgs.runCommand "nvim-treesitter-parsers" { } (
    "mkdir -p $out/parser\n"
    + lib.concatMapStrings (n: ''
      ln -s ${pkgs.vimPlugins.nvim-treesitter.grammarPlugins.${n}}/parser/${n}.so $out/parser/${n}.so
    '') treesitterParserNames
  );

  nvimConfig = pkgs.runCommand "nvim-config" { } ''
    cp -r --no-preserve=mode ${inputs.nvim} $out
    rm $out/lazy-lock.json
  '';

  nvimConfigDir = "${config.xdg.configHome}/nvim";
  nvimLockfile = "${nvimConfigDir}/lazy-lock.json";
in
{
  home.packages = with pkgs; [
    neovim
    tree-sitter

    gnumake

    docker-compose-language-service
    dockerfile-language-server
    gopls
    helm-ls
    lua-language-server
    markdownlint-cli
    marksman
    prettier
    terraform-ls
    tflint
    ty
    typescript-language-server
    yaml-language-server
    yamllint
    zls
  ];

  xdg.configFile."nvim" = {
    source = nvimConfig;
    recursive = true;
  };

  home.activation.nvimUnlinkStaleConfigDir =
    lib.hm.dag.entryBetween [ "linkGeneration" ] [ "writeBoundary" ]
      ''
        if [[ -L ${lib.escapeShellArg nvimConfigDir} ]]; then
          run rm $VERBOSE_ARG ${lib.escapeShellArg nvimConfigDir}
        fi
      '';

  home.activation.nvimLazyLock = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    run rm -f $VERBOSE_ARG ${lib.escapeShellArg nvimLockfile}
    run install -m 0644 ${inputs.nvim}/lazy-lock.json ${lib.escapeShellArg nvimLockfile}
  '';

  xdg.dataFile."nvim/site/parser" = {
    source = "${nvimTreesitterParsers}/parser";
    recursive = true;
  };
}
