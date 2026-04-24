{
  inputs
}:
let
  cfg = config.hardware.sdm845.gadgetfs;
in
{

  imports = [ (inputs.nixos-gadgetfs + "/usb-gadget.nix") ];

  config = lib.mkIf cfg.enable {
    hardware.usb-gadget = {
      enable = true;
      gadgets.g = {
        default = true;
        functions.acm."0" = {};
        functions.ecm.usb0 = {
          deviceAddress = "00:11:22:33:44:55";
          hostAddress = "aa:bb:cc:dd:ee:ff";
        };
        configs.def = {
          id = 1;
          functions = [
            "acm.0"
            "ecm.usb0"
          ];
        };
      };
    };
    networking.interfaces.usb0.ipv4.addresses = [
      {
        address = "10.3.14.1";
        prefixLength = 24;
      }
    ];

  };
}
