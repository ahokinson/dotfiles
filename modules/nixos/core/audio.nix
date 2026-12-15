/**
  Provide desktop audio through PipeWire with real-time scheduling and
  PulseAudio compatibility.
*/
_: {
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
}
