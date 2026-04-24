{config, lib, pkgs, ...}:
let
  cfg = config.sdm845.q6voiced;
in {
  options.sdm845.q6voiced = {
    enable = lib.mkEnableOption "?enable q6voiced";
    card = lib.mkOption {
      type = lib.types.int;
    };
    device = lib.mkOption {
      type = lib.types.int;
    };

  };
  config = lib.mkIf cfg.enable {
    systemd.services.q6voiced = {
      description="Phone voice daemon activation";
      requires=["dbus.socket"];
      after=["dbus.socket"];
      before=["ModemManager.service"];
      wantedBy=["default.target"];
      serviceConfig = {
        Type="simple";
        ExecStart="${pkgs.sdm845.q6voiced}/bin/q6voiced hw:${toString cfg.card},${toString cfg.device}";
      };
    };
  };
}
