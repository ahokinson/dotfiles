# Raspberry Pi 4 notes

## Rebuild

I copy the checkout over SSH and build on the Pi. A fresh install doesn't
trust closures copied by `anders` with `--target-host`.

```sh
rsync -av ~/.dotfiles/ anders@<pi-ip>:~/.dotfiles/
ssh anders@<pi-ip>
cd ~/.dotfiles
sudo nixos-rebuild switch --flake .#pi-hole  # or .#pi-nas
```

## First install

Both Pis boot from the installer's SD card. Keep its `FIRMWARE` and
`NIXOS_SD` partitions intact. [The board config](common.nix) mounts them
by label. Only the [NAS's external SSD](pi-nas/disko-config.nix) uses disko.

1. On an Asahi machine, clone [nixos-raspberrypi](https://github.com/nvmd/nixos-raspberrypi).
   Add my SSH public key to both `nixos` and `root` in `custom-user-config`,
   then build the image in that checkout:

   ```sh
   nix --accept-flake-config build .#installerImages.rpi4
   ```

2. Flash `result/sd-image/*.img.zst` to the SD card, boot with Ethernet
   connected, and look up the address in the router's DHCP leases.
3. SSH in as `root`. Before switching, make sure `anders` exists, has
   sudo access, and can log in with my key. The first rebuild needs a
   password; the [appliance profile](../../../profiles/nixos/appliance.nix)
   enables passwordless sudo and disables root SSH on activation.

   ```sh
   install -d -m 700 -o anders -g users /home/anders/.ssh
   echo '<my public key>' > /home/anders/.ssh/authorized_keys
   chown anders:users /home/anders/.ssh/authorized_keys
   chmod 600 /home/anders/.ssh/authorized_keys
   passwd anders
   ```

4. Keep the root session open while testing a second login as `anders`.
   Run the [rebuild](#rebuild), then verify a fresh SSH login before disconnecting.
