/**
  Compose first-party tools, desktop patches, package fixes, new packages and
  themes into `overlays.default`. Later groups win on duplicate names.

  Cerberus also supplies Tirith and Cupcake. Mitos has no upstream overlay, so
  this overlay selects its package by host platform. Busy NAS is consumed
  directly by Home Manager.
*/
inputs: final: prev:
let
  system = final.stdenv.hostPlatform.system;

  ownToolInputs = [
    inputs.bloom
    inputs.cerberus
    inputs.clipleaks
    inputs.lifesaver
    inputs.pharos
    inputs.psyche
    inputs.reliquary
  ];
  ownTools = prev.lib.foldl' (acc: input: acc // input.overlays.default final prev) { } ownToolInputs;
in
ownTools
// {
  mitos = inputs.mitos.packages.${system}.default;
}
// import ./cosmic { inherit prev; }
// import ./fixes { inherit final prev; }
// import ./packages { inherit final; }
// import ./theme { inherit inputs final prev; }
