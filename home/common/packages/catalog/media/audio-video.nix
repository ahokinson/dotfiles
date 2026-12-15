/**
  Provide audio and video processing tools, format inspection and PortAudio.
*/
{ pkgs, ... }:
with pkgs;
[
  ffmpeg
  mediainfo
  portaudio
  sox
]
