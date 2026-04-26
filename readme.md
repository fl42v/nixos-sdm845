# wtf

an attempt to simplify the installation of "full" nixos on oneplus 6 phones

# what works

* wifi
* graphics
* usb networking
* haptics

# what doesn't (yet)

* modem (the interface isn't brought up but no obvious errors, possible issue with using in-kernel pd-mapper or the kernel config)
* bluetooth (see [pmos wiki](https://wiki.postmarketos.org/wiki/Qualcomm_Snapdragon_845/850_(SDM845/SDM850)#Bluetooth) for what needs to be done)

# untested

* sensors
* camera
* gps

# how to

* add to your flake `inputs`: `nixos-sdm845.url = "github:fl42v/nixos-sdm845`
> NOTE: do NOT use `inputs.nixos-sdm845.nixpkgs.follows = "nixpkgs";` unless you want to rebuild the kernel each time some of the inputs changes;
* add the module to your desired `nixosConfiguration`: `inputs.nixos-sdm845.nixosModules.default`
* enable the module in your system's configuration: `hardware.sdm845.oneplus.enchilada.enable = true;`

# development

the easiest way to change something is to make a local copy somewhere within your main flake directory and clone the repo there (e.g. `<flake_dir>/submodules/nixos-sdm845`), then change the import to `nixos-sdm845 = "./submodules/nixos-sdm845";`, make changes (don't forget to `git add` new files, otherwise nix won't see 'em)

# todo

* what doesn't work
* untested stuff
* more options (e.g. whether to bring-up modem at all, mac address toggles, etc)
* quirks (e.g. devicetree overrides for aftermarket batteries)
* demo flake
* reliable installation methods (op's fastboot sucks, it's better to use `edl` instead)
* partition table changes (op6 only)
* more devices (6t/fajita, poco f1)

# ref

* [nixos-hardware's module for librem 5r4](https://github.com/NixOS/nixos-hardware/tree/master/purism/librem/5r4)
* Chayleaf's [blogpost](https://pavluk.org/blog/2023/12/19/oneplus_6.html) on her experience with doing just that [[archive]](https://web.archive.org/web/20250405092506/https://pavluk.org/blog/2023/12/19/oneplus_6.html), as well as her [dotfiles](https://github.com/chayleaf/dotfiles)
* Matthew Croughan's [nixos-sdm845](https://github.com/MatthewCroughan/nixos-sdm845)
* Device packages from [PostmarketOS](https://gitlab.postmarketos.org/postmarketOS/pmaports/-/tree/master/device/community/device-oneplus-enchilada?ref_type=heads), [Kupfer](https://gitlab.com/kupfer/packages/pkgbuilds/-/tree/dev/device/device-sdm845-oneplus-enchilada) and [mobile-nixos](https://github.com/mobile-nixos/mobile-nixos/tree/development/devices/oneplus-enchilada)
