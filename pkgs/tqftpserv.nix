{
  lib,
  stdenv,
  fetchFromGitHub,
  meson,
  ninja,
  qrtr,
  systemd,
  zstd,
  pkg-config,
  firmwareBase ? "/run/current-system/firmware"
}:

stdenv.mkDerivation rec {
  pname = "tqftpserv";
  version = "git";

  src = fetchFromGitHub {
    owner = "linux-msm";
    repo = "tqftpserv";
    rev = "0e78f03409df27465fea480aacba9eebe9cd9fe0";
    hash = "sha256-5TmMgLzc0r0/cSb2UYDRQeFjIhSZAEsTCUTGLvU+usQ=";
  };

  #sed -ie 's@/lib/firmware/@${firmwareBase}@' translate.c
  postPatch = ''
    substituteInPlace translate.c --replace-fail '/lib/firmware/' '${firmwareBase}'
  '';

  nativeBuildInputs = [
    meson
    pkg-config
    ninja
  ];

  buildInputs = [
    qrtr
    zstd
    systemd
  ];

  meta = {
    description = "Trivial File Transfer Protocol server over AF_QIPCRTR";
    homepage = "https://github.com/linux-msm/tqftpserv";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "tqftpserv";
    platforms = lib.platforms.all;
  };
}
