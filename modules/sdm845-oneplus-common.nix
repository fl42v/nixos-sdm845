{
  lib,
  pkgs,
  inputs,
  ...
}: let
  cfg = config.hardware.sdm845.oneplus;
  firmware2 = let
    baseFw = pkgs.fetchFromGitLab {
      owner = "sdm845-mainline";
      repo = "firmware-oneplus-sdm845";
      rev = "3ec855b2247291c79652b319dfe93f7747363c86";
      sha256 = "sha256-7CaXWOpao+vuFA7xknzbLml2hxTlmuzFCEM99aLD2uk=";
    };
  in pkgs.runCommand "oneplus-sdm845-firmware" {
    inherit baseFw;
  } ''
    mkdir -p $out/lib/firmware
    cp -r $baseFw/lib/firmware/* $out/lib/firmware/
    chmod +w -R $out
    rm -rf $out/lib/firmware/postmarketos
    cp -r $baseFw/lib/firmware/postmarketos/* $out/lib/firmware
    ls -lah $out/lib/firmware/qcom/sdm845

    ${pkgs.tree}/bin/tree $out/lib/firmware/qcom/sdm845

    mkdir -p $out/lib/firmware/qcom/sdm845/OnePlus
    cd $out/lib/firmware/qcom/sdm845/OnePlus
    ln -s ../oneplus6 $out/lib/firmware/qcom/sdm845/OnePlus/enchilada

    mkdir -p $out/lib/firmware/qca/OnePlus
    cd $out/lib/firmware/qca/OnePlus
    ln -s ../oneplus6 $out/lib/firmware/qca/OnePlus/enchilada
  '';
in {
  imports = [ (pkgs.callPackage ./sdm845-common.nix {inherit inputs;}) ];

  options = {
    hardware.sdm845.oneplus = lib.mkOption {
      type = lib.types.submodule {
        options = {
          enable = lib.mkEnableOption "?enable oneplus sdm845 phones";
        };
      };
    };
  };

  config = lib.mkIf cfg.enable {
    hardware.sdm845.enable = true;

    hardware.firmware = [
      firmware2
      pkgs.linux-firmware
    ];
  };
}
