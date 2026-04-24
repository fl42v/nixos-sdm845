{
  lib,
  stdenv,
  fetchFromGitLab,
  meson,
  ninja,
  systemd,
  tinyalsa,
  alsa-lib,
  dbus,
  pkg-config,
  cmake
}:

stdenv.mkDerivation rec {
  pname = "q6voiced";
  version = "unstable-2025-02-09";

  src = fetchFromGitLab {
    domain = "gitlab.postmarketos.org";
    owner = "postmarketOS";
    repo = "q6voiced";
    rev = "c26193c67bf5aa1f94722c1787648907634c71cd";
    hash = "sha256-7sXxpMWLC6QGZnuPtu9ohod0hcKOy0KNDeXn66CiA4k=";
  };

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    cmake
  ];

  buildInputs = [
    systemd
    tinyalsa
    dbus
    alsa-lib
  ];

  meta = {
    description = "";
    homepage = "https://gitlab.postmarketos.org/postmarketOS/q6voiced";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "q6voiced";
    platforms = lib.platforms.all;
  };
}
