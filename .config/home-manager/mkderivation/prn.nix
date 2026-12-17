{
  lib,
  python3Packages,
  fetchFromGitea,
  nix-update-script,
}:

python3Packages.buildPythonApplication (finalAttrs: {
  pname = "prn";
  version = "1.0";
  pyproject = true;

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "lache-sys";
    repo = "prn";
    tag = "v${finalAttrs.version}";
    hash = "sha256-RviAb1og6DrnE8dP73lQJz6A+aEutro5545N5GmBM/w=";
  };

  build-system = [
    python3Packages.uv-build
  ];

  pythonImportsCheck = [
    "prn"
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "";
    homepage = "https://codeberg.org/lache-sys/prn";
    changelog = "https://codeberg.org/lache-sys/prn/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "prn";
  };
})
