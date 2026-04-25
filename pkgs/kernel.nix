{
  lib,
  buildLinux,
  fetchFromGitLab,
  ...
}@args:
let
  src = fetchFromGitLab {
    owner = "sdm845-mainline";
    repo = "linux";
    tag = "sdm845-6.18.2-r0";
    hash = "sha256-soYYU4xY18igqLw/FFv2QJmcV7bgiNDc8GwjKIBVSIc=";
  };

  kernelVersion = rec {
    # Fully constructed string, example: "5.10.0-rc5".
    string = "${
      version + "." + patchlevel + "." + sublevel + (lib.optionalString (extraversion != "") extraversion)
    }";
    file = "${src}/Makefile";
    version = toString (builtins.match ".+VERSION = ([0-9]+).+" (builtins.readFile file));
    patchlevel = toString (builtins.match ".+PATCHLEVEL = ([0-9]+).+" (builtins.readFile file));
    sublevel = toString (builtins.match ".+SUBLEVEL = ([0-9]+).+" (builtins.readFile file));
    # rc, next, etc.
    extraversion = toString (builtins.match ".+EXTRAVERSION = ([a-z0-9-]+).+" (builtins.readFile file));
  };
  modDirVersion = "${kernelVersion.string}-sdm845";
  #modDirVersion = "7.0.0-rc2-next-20260306-sdm845";
  #modDirVersion = "7.0.0-rc6-next-20260402-sdm845";
in

(buildLinux (
  args
  // {
    inherit src;
    modDirVersion = "${modDirVersion}";
    enableCommonConfig = false;
    autoModules = false;
    preferBuiltIn = true;
    ignoreConfigErrors = true;
    defconfig = "defconfig sdm845.config";
    #defconfig = "sdm845.config";

    structuredExtraConfig = with lib.kernel; {
      # test
      QCOM_PD_MAPPER = module;
      # configfs camera
      #USB_CONFIGFS_F_UVC = module;
      # gadgetfs precompiled stuff
      #USB_ZERO = module;
      #USB_AUDIO = module;
      #USB_ETH = module;
      #USB_G_NCM = module;
      #USB_GADGETFS = module;
      #USB_FUNCTIONFS = module;
      #USB_MASS_STORAGE = module;
      #USB_G_SERIAL = module;
      #USB_MIDI_GADGET = module;
      #USB_G_PRINTER = module;
      #USB_CDC_COMPOSITE = module;
      #USB_G_ACM_MS = module;
      #USB_G_MULTI = module;
      #USB_G_HID = module;
      #USB_G_DBGP = module;
      #USB_G_WEBCAM = module;
      #USB_RAW_GADGET = module;
    };

    #'';
    version = "${modDirVersion}";
    extraMeta = {
      platforms = [ "aarch64-linux" ];
      hydraPlatforms = [ "" ];
    };
  }
  // (args.argsOverride or { })
)).overrideAttrs
  (old: {
    postUnpack = ''
      cp ${./arch-arm64-boot-dts-sdm845-Makefile} source/arch/arm64/boot/dts/qcom/Makefile
    '';
    NIX_CFLAGS_COMPILE = "-Wno-error=return-type -Wno-error=implicit-function-declaration -Wno-error=int-conversion";
  })
