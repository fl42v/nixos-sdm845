{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  libinput,
  libxkbcommon,
  libgbm,
  seatd,
  udev,
  wayland,
  libGL,
  vulkan-loader,
  autoPatchelfHook
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "catacomb";
  version = "0-unstable-2026-03-26";

  src = fetchFromGitHub {
    owner = "catacombing";
    repo = "catacomb";
    rev = "7f03c87140855d2d6a117efbb5c8d570ace901bf";
    hash = "sha256-YDC7mIJ8ZeoxYXJ/3VwV5XNMhw6B0d0FVw4iFged2Wk=";
  };

  cargoHash = "sha256-DfRymKugJG/nCLZTwSIpji3sHpJooMxpYg73qMxDO9c=";

  nativeBuildInputs = [
    pkg-config
    autoPatchelfHook
  ];

  runtimeDependencies = [
    wayland
    libGL
    vulkan-loader
  ];

  buildInputs = [
    libinput
    libxkbcommon
    seatd
    udev
    libgbm
  ];

  meta = {
    description = "A Wayland Mobile Compositor";
    homepage = "https://github.com/catacombing/catacomb";
    changelog = "https://github.com/catacombing/catacomb/blob/${finalAttrs.src.rev}/CHANGELOG.md";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "catacomb";
  };
})
