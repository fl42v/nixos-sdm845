{
  lib,
  stdenv,
  stdenvNoCC,
  fetchFromGitLab,
}:

#stdenv.mkDerivation rec {
#  pname = "firmware-oneplus-sdm845";
#  version = "unstable-2024-05-12";
#
#  src = fetchFromGitLab {
#    owner = "sdm845-mainline";
#    repo = "firmware-oneplus-sdm845";
#    rev = "176ca713448c5237a983fb1f158cf3a5c251d775";
#    hash = "sha256-ZrBvYO+MY0tlamJngdwhCsI1qpA/2FXoyEys5FAYLj4=";
#  };
#
#  installPhase = ''
#    runHook preInstall
#    mkdir -p $out/lib/firmware
#    cp -r $src/lib/firmware/{qca,qcom} $out/lib/firmware
#    mkdir $out/lib/firmware/postmarketos
#    cp -r $src/lib/firmware/postmarketos/{qca,tfa98xx.cnt} $out/lib/firmware/postmarketos
#    # whatever needs to be done with fastrpc stuff
#    runHook postInstall
#  '';
#
#  dontStrip = true;
#
#  meta = {
#    description = "";
#    homepage = "https://gitlab.com/sdm845-mainline/firmware-oneplus-sdm845/";
#    # TODO: uncomment after debugging
#    #license = lib.licenses.unfree;
#    maintainers = with lib.maintainers; [ ];
#    mainProgram = "firmware-oneplus-sdm845";
#    platforms = lib.platforms.all;
#  };
#}

stdenvNoCC.mkDerivation {
  name = "firmware-oneplus-sdm845";
  src = fetchFromGitLab {
    owner = "sdm845-mainline";
    repo = "firmware-oneplus-sdm845";
    rev = "176ca713448c5237a983fb1f158cf3a5c251d775";
    hash = "sha256-ZrBvYO+MY0tlamJngdwhCsI1qpA/2FXoyEys5FAYLj4=";
  };
  installPhase = ''
    cp -a . "$out"
    cd "$out/lib/firmware/postmarketos"
    find . -type f,l | xargs -i bash -c 'mkdir -p "$(dirname "../$1")" && mv "$1" "../$1"' -- {}
    cd "$out/usr"
    find . -type f,l | xargs -i bash -c 'mkdir -p "$(dirname "../$1")" && mv "$1" "../$1"' -- {}
    cd ..
    find "$out/lib/firmware/postmarketos" "$out/usr" | tac | xargs rmdir
  '';
  dontStrip = true;
  # not actually redistributable, but who cares
  #meta.license = lib.licenses.unfreeRedistributableFirmware;
}
