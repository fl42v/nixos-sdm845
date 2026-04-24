{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "tremor";
  version = "0-unstable-2026-02-24";

  src = fetchFromGitHub {
    owner = "catacombing";
    repo = "tremor";
    rev = "fc34f10d676052b2c7e49f53d9b70f69c30f196c";
    hash = "sha256-OkImrttzgOcKcgZSVMYT6CtHhgw6+ZpzF6osOoIv9Mk=";
  };

  cargoHash = "sha256-rdUAf9JaXFaCjozuIggwClHx37sgOiIevvRhE/KB0oo=";

  meta = {
    description = "Force-feedback device control utility";
    homepage = "https://github.com/catacombing/tremor";
    changelog = "https://github.com/catacombing/tremor/blob/${finalAttrs.src.rev}/CHANGELOG.md";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "tremor";
  };
})
