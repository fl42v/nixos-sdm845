{
  pkgs,
  inputs,
  config,
  lib,
  ...
}: let
  cfg = config.hardware.sdm845.oneplus.enchilada;
in {
  imports = [
    (pkgs.callPackage ./sdm845-oneplus-common.nix {inherit inputs;})
    ./q6voiced.nix
  ];

  options = {
    hardware.sdm845.oneplus.enchilada = lib.mkOpiton {
      type = lib.types.submodule {
        options = {
          enable = lib.mkEnableOption "?enable oneplus-enchilada";
        };
      };
    };
  };

  # TODO: handle device-specific quirks here, e.g. the aftermarket battery fix for op6/different displays for poco f1
  config = lib.mkIf cfg.enable {
    hardware.sdm845.oneplus.enable = true;
    hardware.deviceTree.name = "qcom/sdm845-oneplus-enchilada.dtb";

    # iio-sensor-proxy with libssc: accelerometer mount matrix
    services.udev.extraRules =  ''
      SUBSYSTEM=="misc", KERNEL=="fastrpc-*", ENV{ACCEL_MOUNT_MATRIX}+="-1, 0, 0; 0, -1, 0; 0, 0, -1"
    '';

    sdm845.q6voiced = {
      enable = true;
      card = 0;
      device = 6;
    };

    # race condition for the display workaround
    boot.kernelParams = [
      "console=ttyMSM0,115200"
      "console=tty0"
    ];

  };
}
