{
  lib,
  stdenv,
  fetchFromGitHub,
  qrtr,
  xz,
  pkg-config
}:

stdenv.mkDerivation rec {
  pname = "pd-mapper";
  version = "1.1";

  src = fetchFromGitHub {
    owner = "linux-msm";
    repo = "pd-mapper";
    rev = "v${version}";
    hash = "sha256-I5/N24KONtNRSub00Mqh1GoMHO2qQKTj/ts2N6DQdPc=";
  };

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [
    qrtr
    xz
  ];

  #the one from mobile-nixos
  #https://github.com/mobile-nixos/mobile-nixos/blob/development/overlay/qrtr/pd-mapper-firmware-path.diff
  postPatch = ''
    sed -ie 's@/lib/firmware/@/run/current-system/sw/share/uncompressed-firmware/@' pd-mapper.c
  '';

  installFlags = [ "prefix=$(out)" ];

  meta = {
    description = "";
    homepage = "https://github.com/linux-msm/pd-mapper";
    license = lib.licenses.bsd3;
    mainProgram = "pd-mapper";
    platforms = lib.platforms.all;
  };
}
