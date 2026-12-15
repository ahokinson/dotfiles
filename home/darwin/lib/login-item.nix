/**
  Create a Home Manager activation step that adds a missing macOS login
  item in the user's session. Existing items with the same name are kept.

  # Inputs

  `lib`, `config`

  : Home Manager library and user configuration.

  `name`

  : Bundle name without `.app` under `~/Applications/Home Manager Apps`.

  # Type

  ```
  { lib, config } -> { name :: String } -> DagEntry
  ```

  # Examples

  ```nix
  let loginItem = import ./home/darwin/lib/login-item.nix { inherit lib config; }; in
  { home.activation.hexLoginItem = loginItem { name = "Hex"; }; }
  ```
*/
{ lib, config }:
{ name }:
lib.hm.dag.entryAfter [ "writeBoundary" ] ''
  run /usr/bin/osascript -e '
    tell application "System Events"
      if not (exists login item "${name}") then
        make login item at end with properties {path:"${config.home.homeDirectory}/Applications/Home Manager Apps/${name}.app", hidden:false}
      end if
    end tell
  '
''
