/**
  Return a flat package list for Home Manager. Every category and leaf accepts
  the same context: `pkgs`, `lib`, `isDarwin`, `forWork` and `sharedFonts`.
  Keep Home Manager options in the parent module.
*/
args:
builtins.concatLists [
  (import ./development args)
  (import ./infrastructure args)
  (import ./media args)
  (import ./personal args)
  (import ./platform args)
  (import ./security args)
  (import ./system args)
]
