/**
  Include cloud CLIs and the Amazon ECR credential helper.
*/
{ pkgs, ... }:
with pkgs;
[
  acli
  amazon-ecr-credential-helper
  awscli2
]
