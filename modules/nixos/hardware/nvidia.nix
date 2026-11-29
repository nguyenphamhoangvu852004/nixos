{ config, pkgs, ... }:
{
  # ⚠️ BẮT BUỘC — thiếu cái này thì build không được
  nixpkgs.config.allowUnfree = true;

  services.xserver.videoDrivers = [
    "amdgpu"
    "nvidia"
  ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement = {
      enable = true;
      finegrained = true; # Turing (GTX 1650) hỗ trợ, giúp tắt GPU khi không dùng
    };
    open = true;
    nvidiaSettings = true;

    # Khai báo explicit để tránh ambiguity
    package = config.boot.kernelPackages.nvidiaPackages.stable;

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
      # ⚠️ Định dạng MỚI: PCI:<bus>@<domain>:<device>:<func>
      # Kiểm tra lại bằng: lspci | grep -i vga
      amdgpuBusId = "PCI:5@0:0:0";
      nvidiaBusId = "PCI:1@0:0:0";
    };
  };
}
