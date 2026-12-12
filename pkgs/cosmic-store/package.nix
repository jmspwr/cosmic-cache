{
  lib,
  fetchFromGitHub,
  rustPlatform,
  libcosmicAppHook,
  aws-lc,
  flatpak,
  glib,
  just,
  openssl,
  pkg-config,
  stdenv,
  zstd,
  nix-update-script,
}:

rustPlatform.buildRustPackage {
  pname = "cosmic-store";
  version = "1.12.0-unstable-2026-12-11";

  src = fetchFromGitHub {
    owner = "pop-os";
    repo = "cosmic-store";
    rev = "1fc9007216325d19fafa87037453e79ca25b3592";
    hash = "sha256-m5lRA2jO/4fc6F0gCEZzBdC1TEGVbxtCnSiLdhyZEYI=";
  };

  cargoHash = "sha256-j3kOxlIx+LMDfa8sHOc1RmMi2+YVXezwQ7EdSzsAWtM=";

  nativeBuildInputs = [
    libcosmicAppHook
    just
    pkg-config
  ];
  buildInputs = [
    glib
    flatpak
    aws-lc
    openssl
    zstd
  ];

  dontUseJustBuild = true;
  dontUseJustCheck = true;

  justFlags = [
    "--set"
    "prefix"
    (placeholder "out")
    "--set"
    "bin-src"
    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-store"
  ];

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version-regex"
      "epoch-(.*)"
    ];
  };

  meta = {
    homepage = "https://github.com/pop-os/cosmic-store";
    description = "App Store for the COSMIC Desktop Environment";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [
      # lilyinstarlight
    ];
    platforms = lib.platforms.linux;
    mainProgram = "cosmic-store";
  };
}
