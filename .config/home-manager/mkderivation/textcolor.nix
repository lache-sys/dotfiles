{
  lib,
  python3Packages,
  fetchFromGitea,
  nix-update-script,
}:

python3Packages.buildPythonApplication (finalAttrs: {
  pname = "textcolor";
  version = "0-unstable-2026-12-10";
  pyproject = true;

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "lache-sys";
    repo = "textcolor";
    rev = "c55c5e25048bfe7de44d5883ea58dea1d77ff4fc";
    hash = "sha256-EU69PPKxa+Ck4c7+KHSLCsttOdQNjrO/BsDguvwmEGk=";
  };

  build-system = [
    python3Packages.uv-build
  ];

  pythonImportsCheck = [
    "textcolor"
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "A Python script inspired by hashColor (https://apps.apple.com/jp/app/hashcolor/id1447058433";
    homepage = "https://codeberg.org/lache-sys/textcolor";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "textcolor";
  };
})
