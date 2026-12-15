{ pkgs, ... }:
with pkgs;
[
  pandoc
  poppler-utils
  python3Packages.pygments
  qpdf
]
