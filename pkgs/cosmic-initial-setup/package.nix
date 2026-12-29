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
  version = "1.12.0-unstable-2026-12-28";

  src = fetchFromGitHub {
    owner = "pop-os";
    repo = "cosmic-initial-setup";
    rev = "f3d8279cf829f5541f54e54e7f8323861e81217f";
    hash = "sha256-x/kWAvrxju8U+JLO5kJslO3wEKRuGIuqvSOJxb13ip0=";
  };

  cargoHash = "sha256-utiDMMHqo7ubvUjc71EIokaUnaeCtbYcQCGI9/lN0SM=";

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
