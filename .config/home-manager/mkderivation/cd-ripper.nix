{
  lib,
  python3Packages,
  fetchFromGitea,
  nix-update-script,
}:

python3Packages.buildPythonApplication (finalAttrs: {
  pname = "cd-ripper";
  version = "1.0";
  pyproject = true;

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "lache-sys";
    repo = "cd-ripper";
    tag = "v${finalAttrs.version}";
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
    changelog = "https://codeberg.org/lache-sys/cd-ripper/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "cd-ripper";
  };
})
