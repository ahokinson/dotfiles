{ lib, hostFacts, ... }:
{
  imports = [
    ./mitos
    ./opencode
  ]
  ++ lib.optionals hostFacts.forWork [
    ./claude
    ./codex
  ];
}
