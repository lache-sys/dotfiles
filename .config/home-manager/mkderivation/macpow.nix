{
  lib,
  rustPlatform,
  fetchFromGitHub,
  nix-update-script,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "macpow";
  version = "0.3.0";
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "k06a";
    repo = "macpow";
    tag = "v${finalAttrs.version}";
    hash = "sha256-OVu3pilND/S5VGRd46XPHNZZdBr+jlLjviStr0BShvg=";
  };

  cargoHash = "sha256-DQeAIJLc3FH05PTkWgNAFoLL6/+taIHh2unOk2XnFTM=";

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Real-time power tree TUI for Apple Silicon";
    homepage = "https://github.com/k06a/macpow";
    changelog = "https://github.com/k06a/macpow/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "macpow";
  };
})
