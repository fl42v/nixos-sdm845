{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  libxkbcommon,
  stdenv,
  libgcc,
  wayland,
  libGL,
  vulkan-loader,
  autoPatchelfHook
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "tabula";
  version = "0-unstable-2025-12-23";

  src = fetchFromGitHub {
    owner = "catacombing";
    repo = "tabula";
    rev = "6ffdfbf88f9a4f511f9a38a10ec49e562142a8ce";
    hash = "sha256-G9kfIoTqO3iRSZZy1kjN8/7isCPOCQGeehBHxMPlHUk=";
  };

  cargoHash = "sha256-LUyLP9zFwyk3PPWeTCVTRSKRXZH1jYLi9rWWW21RdbA=";

  nativeBuildInputs = [
    pkg-config
    autoPatchelfHook
  ];

  buildInputs = [
    libxkbcommon
    libgcc
  ];

  runtimeDependencies = [
    wayland
    libGL
    vulkan-loader
  ];

  meta = {
    description = "Wayland Wallpaper Tool";
    homepage = "https://github.com/catacombing/tabula";
    changelog = "https://github.com/catacombing/tabula/blob/${finalAttrs.src.rev}/CHANGELOG.md";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "tabula";
  };
})
