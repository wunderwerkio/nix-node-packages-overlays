final: prev: let
  version = "12.26.0";
  sha256 = "sha256-Tv9O5LFESX8N+Z2CLnqg06VG/ViAutFVqHNlvHYX7WQ=";
  lib = import ../lib {pkgs = prev;};
in
  lib.overlayNodePackages {
    pnpm-latest = prev.nodePackages.pnpm.override {
      inherit version;
      src = prev.fetchurl {
        inherit sha256;

        url = "https://registry.npmjs.org/pnpm/-/pnpm-${version}.tgz";
      };
    };
  }
