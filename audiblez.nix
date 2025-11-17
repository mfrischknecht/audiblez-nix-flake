{ pkgs, lib }:

with pkgs.python3Packages;

let models = (import ./spacy-models.nix) {
  inherit pkgs;
  languages = [ "en" ];
};

in buildPythonApplication rec {
  pname = "audiblez";
  version = "0.4.9";

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-yOBU/83CJgaQj4drbC+ch78Hv3GRZo9F1W340lZZy2U=";
  };

  patches = [
    ./dependencies.patch
  ];

  postPatch = ''
    # Audiblez uses a rather hacky way to locate and load `libespeak-ng`
    # that relies on the FHS (meaning it fails on NixOS and would at least
    # be non-deterministic on other systems).
    # Since we know the complete path in Nix, we can simply replace that
    # `glob()` call with a hardcoded string containing the correct path.

    substituteInPlace \
      audiblez/core.py \
      --replace-fail \
      "glob('/usr/lib/*/libespeak-ng*')[0]" \
      "'${pkgs.espeak-ng}/lib/libespeak-ng.so'"
  '';

  propagatedBuildInputs = with pkgs; [
      ffmpeg
      espeak-ng 
  ];

  dependencies = models ++ [
    pillow
    wxpython

    torch
    beautifulsoup4
    ebooklib
    soundfile
    pick
    spacy
    kokoro
    misaki
    tabulate
  ];

  doCheck = false;
  pyproject = true;
  build-system = [ poetry-core ];
}
