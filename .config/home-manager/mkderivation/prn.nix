{
  lib,
  python3Packages,
  fetchFromGitea,
  nix-update-script,
}:

python3Packages.buildPythonApplication (finalAttrs: {
  pname = "prn";
  version = "1.0.2";
  pyproject = true;

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "lache-sys";
    repo = "prn";
    tag = "v${finalAttrs.version}";
    hash = "sha256-boO5u4uB4jfLn+TqC2/xtAUsYWHOPJePSeQ/xzmy0zs=";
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
