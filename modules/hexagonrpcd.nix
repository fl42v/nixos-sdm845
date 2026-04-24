{config, lib, pkgs, ...}:
let
  cfg = config.sdm845.hexagonrpcd;
in {
  options.sdm845.hexagonrpcd = {
    enable = lib.mkEnableOption "?enable hexagonrpcd";
    firmwareDir = lib.mkOption {
      type = lib.types.str;
    };
  };
  config = lib.mkIf cfg.enable {
# NOTE: we need to nix EnvironmentFiles, and, possibly, those firmware dirs and stuff
    systemd.services = {
      hexagonrpcd-sdsp = {
        description="Hexagonrpcd SDSP Daemon to support Qualcomm Hexagon SDSP virtual filesystem";
        requires=["dev-fastrpc-sdsp.device"];
        after=["dev-fastrpc-sdsp.device"];
        wantedBy=["multi-user.target"];
        serviceConfig = {
          User="fastrpc";
          Group="fastrpc";
          ExecStart="${pkgs.sdm845.hexagonrpc}/bin/hexagonrpcd -f /dev/fastrpc-sdsp -d sdsp -s -R ${cfg.firmwareDir}";
        };
      };
      #hexagonrpcd-adsp-sensorspd = {
      #  description="Hexagonrpcd ADSP SensorPD Daemon to support Qualcomm Hexagon ADSP virtual filesystem for SensorPD";
      #  requires="dev-fastrpc\x2dsdsp.device";
      #  after="dev-fastrpc\x2dsdsp.device";
      #  wantedBy="multi-user.target";
      #  serviceConfig = {
      #    User="fastrpc";
      #    Group="fastrpc";
      #    EnvironmentFile="/etc/conf.d/hexagonrpcd-adsp-sensorpd";
      #    ExecStart="${pkgs.sdm845.hexagonrpc}/bin/hexagonrpcd -f /dev/fastrpc-adsp -d adsp -R ${cfg.firmwareDir}";
      #  };
      #};
      #hexagonrpcd-adsp-rootpd = {
      #  description="Hexagonrpcd ADSP RootPD Daemon to support Qualcomm Hexagon ADSP virtual filesystem for RootPD";
      #  requires="dev-fastrpc\x2dsdsp.device";
      #  after="dev-fastrpc\x2dsdsp.device";
      #  wantedBy="multi-user.target";
      #  serviceConfig = {
      #    User="fastrpc";
      #    Group="fastrpc";
      #    EnvironmentFile="/etc/conf.d/hexagonrpcd-adsp-rootpd";
      #    ExecStart="${pkgs.sdm845.hexagonrpc}/bin/hexagonrpcd -f /dev/fastrpc-adsp -d adsp -R ${cfg.firmwareDir}";
      #  };
      #};
    };
  };
}
