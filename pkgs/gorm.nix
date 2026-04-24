{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  cairo,
  glib,
  libxkbcommon,
  libxml2,
  pango,
  stdenv,
  wayland,
  libGL,
  vulkan-loader,
  autoPatchelfHook
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "gorm";
  version = "0-unstable-2026-02-08";

  src = fetchFromGitHub {
    owner = "catacombing";
    repo = "gorm";
    rev = "1b950a4ca00b120d670542f650117360c0dfd376";
    hash = "sha256-TwLSXdV6+cd46O8CXjfwpW7EniPoeL51oqBhOj6b81E=";
  };

  cargoHash = "sha256-ro5wml31lM+9kS5OwNdRlvDJfsEvtgVzWU6M53Csw18=";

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
    cairo
    glib
    libxkbcommon
    pango
    wayland
    libxml2
  ];

  meta = {
    description = "Mobile-optimized Linux WiFi settings";
    homepage = "https://github.com/catacombing/gorm";
    changelog = "https://github.com/catacombing/gorm/blob/${finalAttrs.src.rev}/CHANGELOG.md";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "gorm";
  };
})
