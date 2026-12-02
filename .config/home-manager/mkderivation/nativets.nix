{
  lib,
  stdenv,
  fetchFromGitHub,
  pkgs,
  nix-update-script,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "nativets";
  version = "0-unstable-2026-11-30";
  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "tabulasonora";
    repo = "nativets";
    rev = "9021cde821f5547ebc14b0c48747311e5c589a06";
    hash = "sha256-56B2iryXWx74PXWxnkWkqq4lnRgWvgfY8iMLiVYOmnI=";
  };

  nativeBuildInputs = [
    pkgs.cmake
    pkgs.ftxui
    pkgs.ninja
    pkgs.openssl
    pkgs.pkg-config
    pkgs.vcpkg
  ];

  buildInputs = [
    pkgs.catch2_3
    pkgs.cli11
    pkgs.flac
    pkgs.libogg
    pkgs.libvorbis
    pkgs.nlohmann_json
    pkgs.zlib
  ];

  dontUseCmakeConfigure = false;

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Native C++20 implementation of the Roland Sound Canvas VA synth voice. Reads SCCore.dll as data, never as code";
    homepage = "https://github.com/tabulasonora/nativets";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "tabula-sonora";
    platforms = lib.platforms.all;
  };
})
