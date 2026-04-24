{
  lib,
  stdenv,
  fetchFromGitHub,
  udev,
  qrtr,
  qmic,
  pkg-config
}:

stdenv.mkDerivation rec {
  pname = "rmtfs";
  version = "1.2";

  src = fetchFromGitHub {
    owner = "linux-msm";
    repo = "rmtfs";
    rev = "v${version}";
    hash = "sha256-fjyiSl9a98goqd/tQSylcSZFM5NAK9Kaa+5M28wa78U=";
  };

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [
    udev
    qrtr
    qmic
  ];

  #postPatch = ''
  #  sed -ie 's@"libqrtr.h"@<libqrtr.h>@' qmi_rmtfs.h
  #'';

  installFlags = [ "prefix=$(out)" ];

  meta = {
    description = "Qualcomm Remote Filesystem Service Implementation";
    homepage = "https://github.com/linux-msm/rmtfs";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "rmtfs";
    platforms = lib.platforms.all;
  };
}
