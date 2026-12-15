/**
  Relax the Haskell dependency bounds of `language-docker` and `spdx` for
  Hadolint. Remove each override when the pinned Haskell package set builds
  Hadolint with that package's published bounds.
*/
{ prev }: {
  haskellPackages = prev.haskellPackages.override (old: {
    overrides = prev.lib.composeExtensions (old.overrides or (_: _: { })) (
      _hfinal: hprev: {
        language-docker = prev.haskell.lib.doJailbreak hprev.language-docker;
        spdx = prev.haskell.lib.doJailbreak hprev.spdx;
      }
    );
  });
}
