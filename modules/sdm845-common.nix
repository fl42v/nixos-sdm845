{
  config,
  pkgs,
  lib,
  options,
  ...
}: let
  cfg = config.hardware.sdm845;
in {
  imports = [ 
    (pkgs.callPackage ../pkgs/overlay.nix {inherit inputs;})
  ];

  options = {
    hardware.sdm845 = lib.mkOption {
      type = lib.types.submodule {
        options = {
          enable = lib.mkEnableOption "?enable general sdm845-related stuff";
        };
      };
    };
  };

  config = lib.mkIf cfg.enable {

    hardware.uinput.enable = true;
    hardware.deviceTree.enable = true;
    boot = {
      #TODO: are those necessary?
      supportedFilesystems.zfs = lib.mkForce false;
      blacklistedKernelModules = [ "ipa" ];

      kernelParams = [ "rootwait" ];

      loader = {
        grub.enable = lib.mkDefault false;
        systemd-boot.enable = lib.mkDefault true;
      };

      kernelPackages = lib.mkDefault pkgs.sdm845.linuxPackages;
      initrd = {
        allowMissingModules = true;
        systemd.tpm2.enable = false;
      };
    };

    services.udev.extraRules = ''
      SUBSYSTEM=="uio", ATTR{name}=="rmtfs", SYMLINK+="qcom_rmtfs_uio1"
    '';

    systemd.services = lib.mkAfter {

      msm-modem-uim-selection = {
        enable = true;
        before = [ "ModemManager.service" ];
        wantedBy = [ "ModemManager.service" ];
        path = with pkgs; [ libqmi gawk gnugrep ];
        script = ''
          QMICLI_MODEM="qmicli --silent -pd qrtr://0"
          QMI_CARDS=$($QMICLI_MODEM --uim-get-card-status)
          if ! printf "%s" "$QMI_CARDS" | grep -Fq "Primary GW:   session doesn't exist"
          then
              $QMICLI_MODEM --uim-change-provisioning-session='activate=no,session-type=primary-gw-provisioning' > /dev/null
          fi
          FIRST_PRESENT_SLOT=$(printf "%s" "$QMI_CARDS" | grep "Card state: 'present'" -m1 -B1 | head -n1 | cut -c7-7)
          FIRST_PRESENT_AID=$(printf "%s" "$QMI_CARDS" | grep "usim (2)" -m1 -A3 | tail -n1 | awk '{print $1}')
          $QMICLI_MODEM --uim-change-provisioning-session="slot=$FIRST_PRESENT_SLOT,activate=yes,session-type=primary-gw-provisioning,aid=$FIRST_PRESENT_AID" > /dev/null
        '';
        serviceConfig = {
          Type = "oneshot";
          RemainAfterExit = true;
        };
      };

      tqftpserv = {
        description = "Qualcomm QRTR TFTP services (tqftpserv)";
        wantedBy = [ "multi-user.target" ];
        before = [ "network.target" ];
  
        serviceConfig = {
          ExecStart = "${pkgs.sdm845.tqftpserv}/bin/tqftpserv";
          Restart = "on-failure";
          RestartSec = "2s";
          # maybe use dynamicuser
          User = "root";
          Group = "root";
        };
      };

      rmtfs = {
        description = "Qualcomm Remote Filesystem Daemon (rmtfs)";
        wantedBy = [ "multi-user.target" ];
        before = [ "network.target" ];
  
        serviceConfig = {
          ExecStart = "${pkgs.sdm845.rmtfs}/bin/rmtfs -r -P -s";
          Restart = "on-failure";
          RestartSec = "2s";
          # maybe use dynamicuser
          User = "root";
          Group = "root";
        };
      };

      hexagonrpcd-adsp-sensorspd = {
        description = "Daemon to support Qualcomm Hexagon ADSP virtual filesystem for SensorPD";
        wantedBy = [ "multi-user.target" ];
        before = [ "suspend.target" ];
        conflicts = [ "suspend.target" ];
  
        serviceConfig = {
          ExecStart = "${pkgs.hexagonrpc}/bin/hexagonrpcd -f /dev/fastrpc-adsp -d adsp -s";
          Restart = "on-failure";
          # This service shouldn't be run on devices with an SDSP
          ConditionPathExists = [ "!/dev/fastrpc-sdsp" "/dev/fastrpc-adsp" ];
          RestartSec = "3s";
          # maybe use dynamicuser
          User = "root";
          Group = "root";
        };
      };

    };
  };
}
