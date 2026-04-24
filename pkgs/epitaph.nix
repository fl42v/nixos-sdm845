{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  fontconfig,
  freetype,
  libpulseaudio,
  libxkbcommon,
  udev,
  wayland,
  libGL,
  vulkan-loader,
  autoPatchelfHook
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "epitaph";
  version = "0-unstable-2026-03-11";

  src = fetchFromGitHub {
    owner = "catacombing";
    repo = "epitaph";
    rev = "6e5e6e869c93c34aca90a1dcbdb9975d68067a59";
    hash = "sha256-c80fl5AJ2hn3ayGPKvq5Cq9u8CvieXWq0iONpMeNr4o=";
  };

  cargoHash = "sha256-Wbpf4KYbCIZMv/fbSADqDjScnWGHhZFb+QhjjtKEEQc=";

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
    fontconfig
    freetype
    libpulseaudio
    libxkbcommon
    udev
  ];

  meta = {
    description = "A Wayland mobile panel";
    homepage = "https://github.com/catacombing/epitaph";
    changelog = "https://github.com/catacombing/epitaph/blob/${finalAttrs.src.rev}/CHANGELOG.md";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "epitaph";
  };
})
