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
