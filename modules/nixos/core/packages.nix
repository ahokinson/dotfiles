/**
  Install Git system-wide so appliances and workstations can use Git-backed
  flakes independently of Home Manager.
*/
{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    git
  ];
}
