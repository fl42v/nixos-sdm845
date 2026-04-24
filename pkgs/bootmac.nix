{
  lib,
  stdenv,
  fetchFromGitLab,
  makeWrapper,
  bluez,
  util-linux,
  iproute2,
  bash,
}:

stdenv.mkDerivation rec {
  pname = "bootmac";
  version = "unstable-2025-08-15";

  src = fetchFromGitLab {
    domain = "gitlab.postmarketos.org";
    owner = "postmarketOS";
    repo = "bootmac";
    rev = "152f9d09d6c341434530f6ba7119ef95f2ab0acb";
    hash = "sha256-HMXre5oyVhit+nFJlqTiZtZi+GWjn5++2Js/JjqJWus=";
  };

  nativeBuildInputs = [
    makeWrapper
  ];

  buildInputs = [
    bash
    bluez
    util-linux
    iproute2
  ];

  buildPhase = ''
  runHook preBuild
  mkdir -p $out/bin
  cp $src/bootmac $out/bin
  mkdir -p $out/lib/udev/rules.d/
  cp $src/bootmac-{bluetooth,wifi}.rules $out/lib/udev/rules.d/
  cp -r $src/systemd $out/lib/
  runHook postBuild
  '';

  meta = {
    description = "Configures the MAC addresses of WLAN and Bluetooth interfaces at boot";
    homepage = "https://gitlab.postmarketos.org/postmarketOS/bootmac";
    changelog = "https://gitlab.postmarketos.org/postmarketOS/bootmac/-/blob/${src.rev}/CHANGELOG.md";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "bootmac";
    platforms = lib.platforms.all;
  };
}
