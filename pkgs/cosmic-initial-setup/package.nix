{
  lib,
  fetchFromGitHub,
  rustPlatform,
  libcosmicAppHook,
  aws-lc,
  libinput,
  pkg-config,
  udev,
  openssl,
  zstd,
  nix-update-script,
}:

rustPlatform.buildRustPackage {
  pname = "cosmic-initial-setup";
  version = "1.12.0-unstable-2026-12-22";

  src = fetchFromGitHub {
    owner = "pop-os";
    repo = "cosmic-initial-setup";
    rev = "b9af6e5e480b9ac3882e011d8969b9f83c103ce7";
    hash = "sha256-VvKk/k6/YT9prGarNKjNdHZ3VnhElx4U1w6FQOoG+VY=";
  };

  cargoHash = "sha256-4Vl360Gzz34uE9nqIknjW/5y1YdCp6zndvxtVrqtLa0=";

  buildFeatures = [ "nixos" ];

  auditable = false;

  nativeBuildInputs = [
    libcosmicAppHook
    pkg-config
  ];
  buildInputs = [
    aws-lc
    openssl
    libinput
    udev
    zstd
  ];

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version-regex"
      "epoch-(.*)"
    ];
  };

  meta = {
    description = "COSMIC Initial Setup";
    homepage = "https://github.com/pop-os/cosmic-initial-setup";
    license = lib.licenses.gpl3Only;
    mainProgram = "cosmic-initial-setup";
    platforms = lib.platforms.linux;
  };
}
