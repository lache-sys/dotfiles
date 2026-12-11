{
  lib,
  python3Packages,
  fetchFromGitea,
  nix-update-script,
}:

python3Packages.buildPythonApplication (finalAttrs: {
  pname = "cd-ripper";
  version = "0-unstable-2026-12-10";
  pyproject = true;

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "lache-sys";
    repo = "cd-ripper";
    rev = "b0575005c28b47154e607e5065b20c3208142217";
    hash = "sha256-NDwLRLzoLlP+oZ6VbihLvyaiRr/aETUx41GHIGGkek8=";
  };

  build-system = [
    python3Packages.uv-build
  ];

  pythonImportsCheck = [
    "cd_ripper"
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "";
    homepage = "https://codeberg.org/lache-sys/cd-ripper";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "cd-ripper";
  };
})
