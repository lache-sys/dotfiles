{
  lib,
  python3Packages,
  fetchFromGitea,
  nix-update-script,
}:

python3Packages.buildPythonApplication (finalAttrs: {
  pname = "prn";
  version = "0-unstable-2026-12-10";
  pyproject = true;

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "lache-sys";
    repo = "prn";
    rev = "fba386247418e6c44135b2ef07cef89e4ba5aafc";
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
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "prn";
  };
})
