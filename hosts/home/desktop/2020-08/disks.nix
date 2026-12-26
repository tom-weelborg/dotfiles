{
  disko.devices.disk.nixos = {
    type = "disk";
    device = "/dev/disk/by-id/nvme-SPCC_M.2_PCIe_SSD_30017340105";
    content = {
      type = "gpt";
      partitions = {
        ESP = {
          type = "EF00";
          size = "1G";
          content = {
            type = "filesystem";
            format = "vfat";
            mountpoint = "/boot";
            mountOptions = [
              "umask=0077"
            ];
          };
        };
        luks = {
          size = "100%";
          content = {
            type = "luks";
            name = "encrypted-root";
            askPassword = true;
            settings = {
              allowDiscards = true;
            };
            content = {
              type = "btrfs";
              extraArgs = [
                "-f"
              ];
              subvolumes = {
                "/root" = {
                  mountpoint = "/";
                  swap.swapfile.size = "16G";
                };
                "/home" = {
                  mountpoint = "/home";
                };
                "/nix" = {
                  mountpoint = "/nix";
                  mountOptions = [
                    "noatime"
                  ];
                };
              };
            };
          };
        };
      };
    };
  };
}
