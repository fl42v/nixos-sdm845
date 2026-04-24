{
  lib,
  stdenv,
  fetchFromGitHub,
  meson,
  ninja,
}:

stdenv.mkDerivation rec {
  pname = "hexagonrpc";
  version = "0.4.0";

  src = fetchFromGitHub {
    owner = "linux-msm";
    repo = "hexagonrpc";
    rev = "v${version}";
    hash = "sha256-OC6wXBCIW4XznWG0zzxRK3BzWMVK2Jq/gTL36sJV1PE=";
  };

  nativeBuildInputs = [
    meson
    ninja
  ];

  meta = {
    description = "";
    homepage = "https://github.com/linux-msm/hexagonrpc";
    license = lib.licenses.gpl3Only;
    mainProgram = "hexagonrpc";
    platforms = lib.platforms.all;
  };
}
