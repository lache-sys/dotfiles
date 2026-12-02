{
  lib,
  rustPlatform,
  fetchFromGitHub,
  nix-update-script,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "macpow";
  version = "0.1.22";
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "k06a";
    repo = "macpow";
    tag = "v${finalAttrs.version}";
    hash = "sha256-PC49X+l60DvBw+dd0rxG/EOxQVDuDy0G5mIdNWtaj1c=";
  };

  cargoHash = "sha256-JZ4n2Xv7nnRfrVtJRbhydnvbYifXqL1iiXUwBARVceU=";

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
