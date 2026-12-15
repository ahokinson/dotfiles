/**
  Provide Open Policy Agent and Tirith from the workstation package set.
*/
{ pkgs, ... }:
with pkgs;
[
  open-policy-agent
  tirith
]
