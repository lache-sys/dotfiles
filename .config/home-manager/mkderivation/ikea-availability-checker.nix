{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  nix-update-script,
}:

buildNpmPackage (finalAttrs: {
  pname = "ikea-availability-checker";
  version = "2.2.1";
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "Ephigenia";
    repo = "ikea-availability-checker";
    tag = "v${finalAttrs.version}";
    hash = "sha256-GIAO+WMzhHwqJZdE959NK2WA7+3MF131ZKyRj0D7fHY=";
  };

  npmDepsHash = "sha256-qjGxIzPrGXjWg6vhmaLAFRinNvBRcZKS9PG1afMkOnA=";

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Command-Line-Script & Library for checking the availability of specific IKEA products in specific stores and/or countries";
    homepage = "https://github.com/Ephigenia/ikea-availability-checker";
    changelog = "https://github.com/Ephigenia/ikea-availability-checker/blob/${finalAttrs.src.rev}/CHANGELOG.md";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "ikea-availability";
  };
})
