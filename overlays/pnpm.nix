final: prev: let
  version = "12.31.0";
  sha256 = "sha256-AEX/XYnYyfAxjPUL+WYYgX7Hj0psEhP1VwpxTDR/hIg=";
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
