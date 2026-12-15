/**
  Describe the external developer SSD for disko. Verify the selected device
  before formatting; the Pi's boot SD card is managed separately.

  Check the drive's persistent identifier under `/dev/disk/by-id` on the
  target before using this layout.
*/
{
  disko.devices.disk.developer-ssd = {
    type = "disk";
    device = "/dev/disk/by-id/usb-WD_Elements_2621_57583432413535343454354E-0:0";
    content = {
      type = "gpt";
      partitions.developer = {
        size = "100%";
        content = {
          type = "filesystem";
          format = "ext4";
          mountpoint = "/srv/developer";
          mountOptions = [ "noatime" ];
        };
      };
    };
  };
}
