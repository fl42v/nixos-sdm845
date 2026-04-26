{
  lib,
  ...
}:
{
  imports = [
    ../pkgs/overlay.nix
    ./q6voiced.nix
    ./gadgetfs.nix
    ./sdm845-common.nix
    ./sdm845-oneplus-common.nix
    ./sdm845-oneplus-enchilada.nix
  ];

  options = {
    hardware = with lib; {
      sdm845 = {
        enable = mkEnableOption "?enable generic sdm845 stuff";
        q6voiced = {
          enable = mkEnableOption "?enable q6voiced";
          card = mkOption {
            type = types.int;
          };
          device = mkOption {
            type = types.int;
          };
        };
        gadgetfs = {
          enable = lib.mkEnableOption "?configure gadgetfs";
        };

        oneplus = {
          enable = mkEnableOption "?enable generic oneplus stuff";
          enchilada = {
            enable = mkEnableOption "?enable oneplus (6) enchilada";
          };
          # TODO
          fajita = {
            enable = mkEnableOption "?enable oneplus (6t) fajita";
          };
        };
      };
    };
  };
}
