/**
  Provide document conversion, PDF tools and syntax highlighting.
*/
{ pkgs, ... }:
with pkgs;
[
  pandoc
  poppler-utils
  python3Packages.pygments
  qpdf
]
