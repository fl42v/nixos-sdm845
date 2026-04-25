{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nixos-generators = {
      url = "github:nix-community/nixos-generators";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs = {nixpkgs, ...} @ inputs:
  let
    lib = nixpkgs.lib;
    pkgs = nixpkgs.legacyPackages.aarch64-linux;
  in {
    nixpkgs.config.allowUnfree = true;

    packages.aarch64-linux.sdm845-oneplus-enchilada-uboot-bootimg = let
      uboot = pkgs.callPackage ./sdm845-uboot.nix {};
    in pkgs.runCommand "sdm845-oneplus-enchilada-uboot-bootimg" {
      nativeBuildInputs = with pkgs; [
        android-tools
      ];
    } ''
      cp ${uboot}/u-boot-nodtb.bin ./u-boot-nodtb.bin
      cp ${uboot}/sdm845-oneplus-enchilada.dtb ./sdm845-oneplus-enchilada.dtb
      gzip ./u-boot-nodtb.bin
      cat ./u-boot-nodtb.bin.gz ${uboot}/sdm845-oneplus-enchilada.dtb > ubootwithdtb
      mkbootimg \
        --kernel ./ubootwithdtb \
        --base "0x0" \
        --ramdisk /dev/null \
        --kernel_offset "0x8000" \
        --pagesize 4096 \
        -o $out
    '';

    nixosModules.default = (import ./modules);
  };
}
