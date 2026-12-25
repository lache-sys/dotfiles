{
  lib,
  python3Packages,
  fetchFromGitea,
  nix-update-script,
}:

python3Packages.buildPythonApplication (finalAttrs: {
  pname = "textcolor";
  version = "1.0.2";
  pyproject = true;

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "lache-sys";
    repo = "textcolor";
    tag = "v${finalAttrs.version}";
    hash = "sha256-RABjooEPnLLuV8l+0U8BDIH47TJzejxZfIJKhD5/3/Y=";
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
    changelog = "https://codeberg.org/lache-sys/textcolor/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "textcolor";
  };
})
