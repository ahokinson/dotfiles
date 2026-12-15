/**
  Provide kubectl and Helm for cluster administration.
*/
{ pkgs, ... }:
with pkgs;
[
  kubectl
  kubernetes-helm
]
