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
          #linux            = (prev.callPackage ./linux-sdm845.nix {});
          #linuxPackages    = (prev.linuxPackagesFor final.sdm845.linux);
          linuxPackages = prev.linuxPackagesFor (
            prev.callPackage ./kernel.nix {
              src = inputs.linux-sdm845;
            }
          );
        };
	catacombPkgs = {
          catacomb   = (prev.callPackage ./catacomb.nix {});
          epitaph    = (prev.callPackage ./epitaph.nix {});
          gorm       = (prev.callPackage ./gorm.nix {});
          tabula     = (prev.callPackage ./tabula.nix {});
          tremor     = (prev.callPackage ./tremor.nix {});
          tzompantli = (prev.callPackage ./tzompantli.nix {});
	};
      })
    ];
  };
}
