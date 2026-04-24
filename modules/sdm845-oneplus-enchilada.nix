{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.hardware.sdm845.oneplus.enchilada;
in {

  config = lib.mkIf cfg.enable {
    # iio-sensor-proxy with libssc: accelerometer mount matrix
    services.udev.extraRules =  ''
      SUBSYSTEM=="misc", KERNEL=="fastrpc-*", ENV{ACCEL_MOUNT_MATRIX}+="-1, 0, 0; 0, -1, 0; 0, 0, -1"
    '';

    hardware.deviceTree.name = "qcom/sdm845-oneplus-enchilada.dtb";

    hardware.sdm845 = {
      oneplus.enable = true;
      gadgetfs.enable = true;
      q6voiced = {
        enable = true;
        card = 0;
        device = 6;
      };
    };

    # race condition for the display workaround
    boot.kernelParams = [
      "console=ttyMSM0,115200"
      "console=tty0"
    ];
  };
}
