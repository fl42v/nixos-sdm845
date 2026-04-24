{
  lib,
  rustPlatform,
  fetchFromGitHub,
  fetchgit,
  runCommand,
  pkg-config,
  fontconfig,
  freetype,
  libxkbcommon,
  clangStdenv,
  linkFarm,
  gn,
  ninja,
  wayland,
  python3,
  libGL,
  egl-wayland,
  libglvnd,
  vulkan-loader,
  autoPatchelfHook
}:

rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
  pname = "tzompantli";
  version = "0-unstable-2025-12-18";

  src = fetchFromGitHub {
    owner = "catacombing";
    repo = "tzompantli";
    rev = "0b6fd11893f5e0776e52c6f21c690706aa87534f";
    hash = "sha256-TL9t47KZ3iSNmPU9iJHytnrg3E92JmnxKf5L9lOOm+U=";
  };

  cargoHash = "sha256-DmmLDmf7y3Z8rv2U7+AWvwmp5qr+kQch/uZ2+WssIr8=";

  SKIA_SOURCE_DIR =
    let
      repo = fetchFromGitHub {
        owner = "rust-skia";
        repo = "skia";
        # see rust-skia:skia-bindings/Cargo.toml#package.metadata skia
        tag = "m143-0.90.0";
        hash = "sha256-wDbQ6JkV3Kahz/WsOTE6mLpI4cPfKKy8a3IpQ3b1uDY=";
      };
      # The externals for skia are taken from skia/DEPS
      externals = linkFarm "skia-externals" (
        lib.mapAttrsToList (name: value: {
          inherit name;
          path = fetchgit value;
        }) (lib.importJSON ./skia-externals.json)
      );
    in
    runCommand "source" { } ''
      cp -R ${repo} $out
      chmod -R +w $out
      ln -s ${externals} $out/third_party/externals
    '';

  SKIA_GN_COMMAND = "${gn}/bin/gn";
  SKIA_NINJA_COMMAND = "${ninja}/bin/ninja";

  nativeBuildInputs = [
    pkg-config
    rustPlatform.bindgenHook
    autoPatchelfHook
    python3
  ];

  runtimeDependencies = [
    wayland
    libGL
    vulkan-loader
    egl-wayland
    libglvnd
  ];

  buildInputs = [
    fontconfig
    freetype
    libxkbcommon
  ];

  doCheck = false;

  meta = {
    description = "A Wayland mobile application drawer";
    homepage = "https://github.com/catacombing/tzompantli";
    changelog = "https://github.com/catacombing/tzompantli/blob/${finalAttrs.src.rev}/CHANGELOG.md";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "tzompantli";
  };
})
