/**
  Disable TorchCodec build and install checks in the Python package set.
  Restore both once the MP3 fixture matches the packaged encoder or upstream
  handles the difference.
*/
{ prev }: {
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (_pyFinal: pyPrev: {
      torchcodec = pyPrev.torchcodec.overrideAttrs (_: {
        doCheck = false;
        doInstallCheck = false;
      });
    })
  ];
}
