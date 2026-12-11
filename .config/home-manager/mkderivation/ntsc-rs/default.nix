{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  fontconfig,
  glib,
  gst_all_1,
  libwebp,
  libxkbcommon,
  openssl,
  vulkan-loader,
  stdenv,
  wayland,
  nix-update-script,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "ntsc-rs";
  version = "0.9.7";
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "ntsc-rs";
    repo = "ntsc-rs";
    tag = "v${finalAttrs.version}";
    hash = "sha256-av91Iile7GsTbWRnmGyZrNHPx6IvNl3vK054l5yRhwE=";
    fetchSubmodules = true;
  };

  cargoHash = "sha256-tEC0W8A+vSMjqfL34vRHFhmd/IvvGvpa3WmSG0mBJdA=";

  patches = [
    ./patches/cargo.patch
  ];

  nativeBuildInputs = [
    pkg-config
    rustPlatform.bindgenHook
  ];

  buildInputs = [
    fontconfig
    glib
    gst_all_1.gst-plugins-base
    gst_all_1.gstreamer
    libwebp
    libxkbcommon
    openssl
    vulkan-loader
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    wayland
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Free, open-source VHS effect";
    homepage = "https://github.com/ntsc-rs/ntsc-rs";
    changelog = "https://github.com/ntsc-rs/ntsc-rs/releases/tag/${finalAttrs.src.tag}";
    license = with lib.licenses; [
      isc
      mit
      tost
    ];
    maintainers = with lib.maintainers; [ ];
    mainProgram = "ntsc-rs";
  };
})
