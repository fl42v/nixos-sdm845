{
  lib,
  buildLinux,
  fetchFromGitLab,
  ...
}@args:
let
  src = fetchFromGitLab {
    owner = "sdm845-mainline";
    repo = "linux";
    tag = "sdm845-6.18.2-r0";
    hash = "sha256-soYYU4xY18igqLw/FFv2QJmcV7bgiNDc8GwjKIBVSIc=";
  };

  kernelVersion = rec {
    string = "${
      version + "." + patchlevel + "." + sublevel + (lib.optionalString (extraversion != "") extraversion)
    }";
    file = "${src}/Makefile";
    version = toString (builtins.match ".+VERSION = ([0-9]+).+" (builtins.readFile file));
    patchlevel = toString (builtins.match ".+PATCHLEVEL = ([0-9]+).+" (builtins.readFile file));
    sublevel = toString (builtins.match ".+SUBLEVEL = ([0-9]+).+" (builtins.readFile file));
    # rc, next, etc.
    extraversion = toString (builtins.match ".+EXTRAVERSION = ([a-z0-9-]+).+" (builtins.readFile file));
  };
  modDirVersion = "${kernelVersion.string}-sdm845";
  #modDirVersion = "7.0.0-rc2-next-20260306-sdm845";
  #modDirVersion = "7.0.0-rc6-next-20260402-sdm845";
in

(buildLinux (
  args
  // {
    inherit src;
    modDirVersion = "${modDirVersion}";
    enableCommonConfig = false;
    autoModules = false;
    preferBuiltIn = true;
    ignoreConfigErrors = true;
    defconfig = "defconfig sdm845.config";
    #defconfig = "sdm845.config";

    structuredExtraConfig = with lib.kernel; {
      # test
      QCOM_PD_MAPPER = module;
      # configfs camera
      #USB_CONFIGFS_F_UVC = module;
      # gadgetfs precompiled stuff
      #USB_ZERO = module;
      #USB_AUDIO = module;
      #USB_ETH = module;
      #USB_G_NCM = module;
      #USB_GADGETFS = module;
      #USB_FUNCTIONFS = module;
      #USB_MASS_STORAGE = module;
      #USB_G_SERIAL = module;
      #USB_MIDI_GADGET = module;
      #USB_G_PRINTER = module;
      #USB_CDC_COMPOSITE = module;
      #USB_G_ACM_MS = module;
      #USB_G_MULTI = module;
      #USB_G_HID = module;
      #USB_G_DBGP = module;
      #USB_G_WEBCAM = module;
      #USB_RAW_GADGET = module;

      # required to get firewall working
      NETFILTER = yes;
      BRIDGE_NETFILTER = module;
      NETFILTER_NETLINK_HOOK = module;
      NF_CONNTRACK = module;
      NF_CONNTRACK_ZONES = yes;
      NF_CONNTRACK_PROCFS = yes;
      NF_CONNTRACK_EVENTS = yes;
      NF_CONNTRACK_TIMEOUT = yes;
      NF_CONNTRACK_TIMESTAMP = yes;
      NF_CONNTRACK_AMANDA = module;
      NF_CONNTRACK_FTP = module;
      NF_CONNTRACK_H323 = module;
      NF_CONNTRACK_IRC = module;
      NF_CONNTRACK_NETBIOS_NS = module;
      NF_CONNTRACK_SNMP = module;
      NF_CONNTRACK_PPTP = module;
      NF_CONNTRACK_SANE = module;
      NF_CONNTRACK_SIP = module;
      NF_CONNTRACK_TFTP = module;
      NF_CT_NETLINK = module;
      NF_TABLES = module;
      NF_TABLES_INET = yes;
      NF_TABLES_NETDEV = yes;
      NFT_NUMGEN = module;
      NFT_CT = module;
      NFT_CONNLIMIT = module;
      NFT_LOG = module;
      NFT_LIMIT = module;
      NFT_MASQ = module;
      NFT_REDIR = module;
      NFT_NAT = module;
      NFT_TUNNEL = module;
      NFT_QUOTA = module;
      NFT_REJECT = module;
      NFT_COMPAT = module;
      NFT_HASH = module;
      NFT_FIB_INET = module;
      NFT_SOCKET = module;
      NFT_OSF = module;
      NFT_TPROXY = module;
      NFT_SYNPROXY = module;
      NF_FLOW_TABLE = module;
      NETFILTER_XT_TARGET_AUDIT = module;
      NETFILTER_XT_TARGET_CHECKSUM = module;
      NETFILTER_XT_TARGET_CLASSIFY = module;
      NETFILTER_XT_TARGET_CONNMARK = module;
      NETFILTER_XT_TARGET_CT = module;
      NETFILTER_XT_TARGET_DSCP = module;
      NETFILTER_XT_TARGET_HL = module;
      NETFILTER_XT_TARGET_HMARK = module;
      NETFILTER_XT_TARGET_IDLETIMER = module;
      NETFILTER_XT_TARGET_LED = module;
      NETFILTER_XT_TARGET_LOG = module;
      NETFILTER_XT_TARGET_MARK = module;
      NETFILTER_XT_NAT = module;
      NETFILTER_XT_TARGET_NETMAP = module;
      NETFILTER_XT_TARGET_NFLOG = module;
      NETFILTER_XT_TARGET_NFQUEUE = module;
      NETFILTER_XT_TARGET_REDIRECT = module;
      NETFILTER_XT_TARGET_MASQUERADE = module;
      NETFILTER_XT_TARGET_TEE = module;
      NETFILTER_XT_TARGET_TPROXY = module;
      NETFILTER_XT_TARGET_TCPMSS = module;
      NETFILTER_XT_TARGET_TCPOPTSTRIP = module;
      NETFILTER_XT_MATCH_ADDRTYPE = module;
      NETFILTER_XT_MATCH_BPF = module;
      NETFILTER_XT_MATCH_CGROUP = module;
      NETFILTER_XT_MATCH_CLUSTER = module;
      NETFILTER_XT_MATCH_COMMENT = module;
      NETFILTER_XT_MATCH_CONNBYTES = module;
      NETFILTER_XT_MATCH_CONNLABEL = module;
      NETFILTER_XT_MATCH_CONNLIMIT = module;
      NETFILTER_XT_MATCH_CONNMARK = module;
      NETFILTER_XT_MATCH_CONNTRACK = module;
      NETFILTER_XT_MATCH_CPU = module;
      NETFILTER_XT_MATCH_DCCP = module;
      NETFILTER_XT_MATCH_DEVGROUP = module;
      NETFILTER_XT_MATCH_DSCP = module;
      NETFILTER_XT_MATCH_ESP = module;
      NETFILTER_XT_MATCH_HASHLIMIT = module;
      NETFILTER_XT_MATCH_HELPER = module;
      NETFILTER_XT_MATCH_IPCOMP = module;
      NETFILTER_XT_MATCH_IPRANGE = module;
      NETFILTER_XT_MATCH_IPVS = module;
      NETFILTER_XT_MATCH_LENGTH = module;
      NETFILTER_XT_MATCH_LIMIT = module;
      NETFILTER_XT_MATCH_MAC = module;
      NETFILTER_XT_MATCH_MARK = module;
      NETFILTER_XT_MATCH_MULTIPORT = module;
      NETFILTER_XT_MATCH_NFACCT = module;
      NETFILTER_XT_MATCH_OSF = module;
      NETFILTER_XT_MATCH_OWNER = module;
      NETFILTER_XT_MATCH_PHYSDEV = module;
      NETFILTER_XT_MATCH_PKTTYPE = module;
      NETFILTER_XT_MATCH_QUOTA = module;
      NETFILTER_XT_MATCH_RATEEST = module;
      NETFILTER_XT_MATCH_REALM = module;
      NETFILTER_XT_MATCH_RECENT = module;
      NETFILTER_XT_MATCH_SOCKET = module;
      NETFILTER_XT_MATCH_STATE = module;
      NETFILTER_XT_MATCH_STATISTIC = module;
      NETFILTER_XT_MATCH_STRING = module;
      NETFILTER_XT_MATCH_TCPMSS = module;
      NETFILTER_XT_MATCH_TIME = module;
      NETFILTER_XT_MATCH_U32 = module;
      IP_SET = module;
      IP_VS = module;
      IP_VS_IPV6 = yes;
      IP_VS_PROTO_TCP = yes;
      IP_VS_PROTO_UDP = yes;
      IP_VS_PROTO_ESP = yes;
      IP_VS_PROTO_AH = yes;
      IP_VS_PROTO_SCTP = yes;
      IP_VS_RR = module;
      IP_VS_WRR = module;
      IP_VS_LC = module;
      IP_VS_WLC = module;
      IP_VS_FO = module;
      IP_VS_OVF = module;
      IP_VS_LBLC = module;
      IP_VS_LBLCR = module;
      IP_VS_DH = module;
      IP_VS_SH = module;
      IP_VS_MH = module;
      IP_VS_SED = module;
      IP_VS_NQ = module;
      IP_VS_TWOS = module;
      IP_VS_NFCT = yes;
      NFT_DUP_IPV4 = module;
      NFT_FIB_IPV4 = module;
      NF_TABLES_ARP = yes;
      NF_LOG_ARP = module;
      NF_LOG_IPV4 = module;
      IP_NF_IPTABLES = module;
      IP_NF_MATCH_AH = module;
      IP_NF_MATCH_ECN = module;
      IP_NF_MATCH_RPFILTER = module;
      IP_NF_MATCH_TTL = module;
      IP_NF_TARGET_REJECT = module;
      IP_NF_TARGET_SYNPROXY = module;
      IP_NF_TARGET_ECN = module;
      NFT_DUP_IPV6 = module;
      NFT_FIB_IPV6 = module;
      IP6_NF_IPTABLES = module;
      IP6_NF_MATCH_AH = module;
      IP6_NF_MATCH_EUI64 = module;
      IP6_NF_MATCH_FRAG = module;
      IP6_NF_MATCH_OPTS = module;
      IP6_NF_MATCH_HL = module;
      IP6_NF_MATCH_IPV6HEADER = module;
      IP6_NF_MATCH_MH = module;
      IP6_NF_MATCH_RPFILTER = module;
      IP6_NF_MATCH_RT = module;
      IP6_NF_MATCH_SRH = module;
      IP6_NF_TARGET_REJECT = module;
      IP6_NF_TARGET_SYNPROXY = module;
      IP6_NF_TARGET_NPT = module;
      NF_TABLES_BRIDGE = module;
      NF_CONNTRACK_BRIDGE = module;
      BRIDGE_NF_EBTABLES = module;
      IP_SCTP = module;
      RDS = module;
      TIPC = module;
      ATM = module;
      L2TP = module;
      BRIDGE = module;
      BRIDGE_VLAN_FILTERING = yes;
      NET_DSA = module;
      VLAN_8021Q = module;
      VLAN_8021Q_GVRP = yes;
      VLAN_8021Q_MVRP = yes;
      LLC2 = module;
      ATALK = module;
      X25 = module;
      LAPB = module;
      PHONET = module;
      IEEE802154 = module;
      NET_SCHED = yes;
      NET_SCH_HTB = yes;
      NET_SCH_HFSC = module;
      NET_SCH_PRIO = yes;
      NET_SCH_MULTIQ = yes;
      NET_SCH_RED = module;
      NET_SCH_SFB = module;
      NET_SCH_SFQ = module;
      NET_SCH_TEQL = module;
      NET_SCH_TBF = module;
      NET_SCH_CBS = module;
      NET_SCH_ETF = module;
      NET_SCH_TAPRIO = module;
      NET_SCH_GRED = module;
      NET_SCH_NETEM = module;
      NET_SCH_DRR = module;
      NET_SCH_MQPRIO = module;
      NET_SCH_SKBPRIO = module;
      NET_SCH_CHOKE = module;
      NET_SCH_QFQ = module;
      NET_SCH_CODEL = module;
      NET_SCH_FQ_CODEL = module;
      NET_SCH_CAKE = module;
      NET_SCH_FQ = module;
      NET_SCH_HHF = module;
      NET_SCH_PIE = module;
      NET_SCH_PLUG = module;
      NET_SCH_ETS = module;
      NET_SCH_DUALPI2 = module;
      NET_CLS_BASIC = module;
      NET_CLS_ROUTE4 = module;
      NET_CLS_FW = module;
      NET_CLS_U32 = module;
      NET_CLS_FLOW = module;
      NET_CLS_CGROUP = module;
      NET_CLS_BPF = module;
      NET_CLS_FLOWER = module;
      NET_CLS_MATCHALL = module;
      NET_EMATCH = yes;
      NET_EMATCH_CMP = module;
      NET_EMATCH_NBYTE = module;
      NET_EMATCH_U32 = module;
      NET_EMATCH_META = module;
      NET_EMATCH_TEXT = module;
      NET_EMATCH_IPSET = module;
      NET_EMATCH_IPT = module;
      NET_CLS_ACT = yes;
      NET_ACT_POLICE = module;
      NET_ACT_GACT = module;
      DCB = yes;
      BATMAN_ADV = module;
      OPENVSWITCH = module;
      VSOCKETS = module;
      NETLINK_DIAG = module;
      HSR = module;
      QRTR_SMD = module;
      QRTR_TUN = module;
      CGROUP_NET_PRIO = yes;
      BPF_STREAM_PARSER = yes;

    };

    #'';
    version = "${modDirVersion}";
    extraMeta = {
      platforms = [ "aarch64-linux" ];
      hydraPlatforms = [ "" ];
    };
  }
  // (args.argsOverride or { })
)).overrideAttrs
  (old: {
    postUnpack = ''
      cp ${./arch-arm64-boot-dts-sdm845-Makefile} source/arch/arm64/boot/dts/qcom/Makefile
    '';
    NIX_CFLAGS_COMPILE = "-Wno-error=return-type -Wno-error=implicit-function-declaration -Wno-error=int-conversion";
  })
