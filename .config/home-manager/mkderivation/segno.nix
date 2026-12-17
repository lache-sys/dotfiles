{
  lib,
  python3Packages,
  fetchFromGitHub,
  nix-update-script,
}:

python3Packages.buildPythonApplication (finalAttrs: {
  pname = "segno";
  version = "1.6.6";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "heuer";
    repo = "segno";
    tag = finalAttrs.version;
    hash = "sha256-A6lESmVogypit0SDeG4g9axn3+welSqTt1A17BNLmvU=";
  };

  build-system = [
    python3Packages.flit-core
  ];

  dependencies = with python3Packages; [
    importlib-metadata
  ];

  pythonImportsCheck = [
    "segno"
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Python QR Code and Micro QR Code encoder";
    homepage = "https://github.com/heuer/segno";
    changelog = "https://github.com/heuer/segno/blob/${finalAttrs.src.rev}/CHANGES.rst";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "segno";
  };
})
