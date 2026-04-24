# https://gitlab.com/kupfer/packages/pkgbuilds/-/blob/dev/device/qrtr-git/PKGBUILD
{
  lib,
  stdenv,
  fetchFromGitHub,
  pkg-config,
  meson,
# kupfer binds to linux-headers instead of systemd, tho
  systemd,
  cmake,
  ninja,
}:

stdenv.mkDerivation rec {
  pname = "qrtr";
  version = "1.2";

  src = fetchFromGitHub {
    owner = "linux-msm";
    repo = pname;
    rev = "a38e9afbe76270262dc157749602229b8b681f09";
    hash = "sha256-KxWDiTl+vbGZpB+OWYvH2/NvCWCJXZcpegAnkrG0UIo=";
  };

  buildInputs = [
    systemd
  ];

  nativeBuildInputs = [
    pkg-config
    meson
    cmake
    ninja
  ];

  meta = {
    description = "Userspace reference for net/qrtr in the Linux kernel";
    homepage = "https://github.com/linux-msm/qrtr";
    license = lib.licenses.bsd3;
    mainProgram = "qrtr";
    platforms = lib.platforms.all;
  };
}
