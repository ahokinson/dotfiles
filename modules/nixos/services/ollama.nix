/**
  Run Ollama with Vulkan acceleration and pull the model IDs declared in
  `shared/ai/models.nix`.

  Vulkan supports both the Framework's AMD graphics and the Studio's Asahi
  driver. The API listens on loopback for Open WebUI.
*/
{ pkgs, selfPath, ... }:
{
  services.ollama = {
    enable = true;
    package = pkgs.ollama-vulkan;
    host = "127.0.0.1";
    environmentVariables = {
      OLLAMA_MAX_LOADED_MODELS = "1";
    };
    loadModels = builtins.attrNames (import (selfPath "shared/ai/models.nix"));
    syncModels = true;
  };

  systemd.services.ollama.serviceConfig.Restart = "on-failure";
}
