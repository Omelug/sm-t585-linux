{
  description = "SM-T585 Linux build environment";

  inputs.nixpkgs.url = "nixpkgs";

  outputs = { self, nixpkgs }: let
    pkgs = nixpkgs.legacyPackages.x86_64-linux;
    cross = pkgs.pkgsCross.aarch64-multiplatform.stdenv.cc;
  in {
    devShells.x86_64-linux.default = pkgs.mkShell {
      nativeBuildInputs = [
        cross
        pkgs.gnumake
        pkgs.bc
        pkgs.bison
        pkgs.flex
        pkgs.openssl
        pkgs.elfutils
        pkgs.dtc        # libfdt for dtbtool-exynos
        pkgs.python3
        pkgs.cpio
        pkgs.zstd
        pkgs.android-tools  # mkbootimg
        pkgs.git
        pkgs.perl
        pkgs.kmod       # depmod
        pkgs.rsync
      ];

      # build.sh expects aarch64-linux-gnu-, nixpkgs cross uses aarch64-unknown-linux-gnu-
      shellHook = ''
        export CROSS_COMPILE=${cross.targetPrefix}
        export ARCH=arm64
        export HOSTCC=gcc
        export HOSTCXX=g++
      '';
    };
  };
}
