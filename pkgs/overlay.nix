{ inputs, ... }: {
  config = {
    nixpkgs.overlays = [
      (final: prev: {
        sdm845 = {
          bootmac          = (prev.callPackage ./bootmac.nix {});
          q6voiced         = (prev.callPackage ./q6voiced.nix {});
          rmtfs            = (prev.callPackage ./rmtfs.nix {});
          tqftpserv        = (prev.callPackage ./tqftpserv.nix {});
          firmware.oneplus = (prev.callPackage ./firmware-oneplus-sdm845.nix {});
          linuxPackages = prev.linuxPackagesFor (prev.callPackage ./kernel.nix {});
        };
      })
    ];
  };
}
