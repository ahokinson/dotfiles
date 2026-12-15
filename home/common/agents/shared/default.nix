/**
  Map selected shared documents into Home Manager file entries under a
  caller-supplied prefix. The `docs` directory is linked recursively.

  # Inputs

  `selfPath`

  : Resolve a path from the flake root.

  `prefix`, `names`

  : Destination directory followed by a list of names under `agents/shared`.

  # Type

  ```
  { selfPath } -> String -> [ String ] -> AttrSet
  ```

  # Examples

  ```nix
  let files = import ./home/common/agents/shared { inherit selfPath; }; in
  files ".claude" [ "docs" "SOUL.md" ]
  ```
*/
{ selfPath }:
prefix: names:
builtins.listToAttrs (
  map (name: {
    name = "${prefix}/${name}";
    value = {
      source = selfPath "home/common/agents/shared/${name}";
      recursive = name == "docs";
    };
  }) names
)
