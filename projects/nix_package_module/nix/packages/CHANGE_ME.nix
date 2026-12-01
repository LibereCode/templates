{
  stdenv,
  curl,
  git,
  lib,

  ## used in pkgs.the_package_overrides {};
  foobarAttrs ? { },
}:
let
  inherit (lib) platforms;

  gitHostURL = ???;

  gitRev = ???;
in
stdenv.mkDerivation rec {
  pname = ???;
  version = ???;

  src = fetchGit {
    url = "${gitHostURL}/${pname}";
    rev = gitRev;
  };

  nativeBuildInputs = [
    git
  ];
  buildInputs = [
    curl
  ];

  # makeFlags = [
  #   "ROOT_DIR=$(out)"
  #   "BIN_DIR=$(out)/bin"
  #
  #   "GIT_HASH=${gitRev}"
  #   "GIT_DATE=${version}"
  #   "GIT_BRANCH=master"
  #   "GIT_REMOTE=${gitHostURL}/${pname}"
  # ];

  # preBuild = ''
  #   makeFlagsArray+=(
  #     CFLAGS="-Wall -Wextra -O2 -Isrc -I${libxml2.dev}/include/libxml2"
  #     LIBS="-lbeaker -lcurl -lxml2 -lpthread -lm -lssl -lcrypto"
  #   )
  # '';

  installPhase = ''
    mkdir -p $out

    install -m755 bin/${pname} $out/bin/${pname}

  '';

  meta = {
    description = ???;
    platforms = platforms.linux;
    license = lib.licenses.???;
  };
}
