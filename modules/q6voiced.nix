{config, lib, pkgs, ...}:
let
  cfg = config.hardware.sdm845.q6voiced;
in {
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
