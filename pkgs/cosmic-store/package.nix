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
  version = "1.12.0-unstable-2026-12-29";

  src = fetchFromGitHub {
    owner = "pop-os";
    repo = "cosmic-store";
    rev = "561655364f0488645e7c93b5119f4bdff0a1cc9d";
    hash = "sha256-qfenrewip8oZI0HfQo3H6FniH7dL2w7JBgqG2H2IuNU=";
  };

  cargoHash = "sha256-YXHmc3gPLV/zp34PGkDPjWKxggww3Qi6A926wSph8nY=";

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
