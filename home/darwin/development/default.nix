/**
  Configure the work Mac with Docker and Colima so the host CLI can resolve
  ECR credentials. Personal Macs use Podman instead. All Macs sign the local
  Reliquary copy.
*/
{ hostFacts, ... }:
{
  imports = [
    ./reliquary-codesign.nix
    (if hostFacts.forWork then ./docker.nix else ./podman.nix)
  ];
}
