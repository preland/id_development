{
  description = "Interview game: speech helpers (whisper.cpp, espeak-ng, piper, PipeWire)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          pkgs.whisper-cpp
          pkgs.espeak-ng
          pkgs.pipewire
          pkgs.curl
          pkgs.piper-tts
        ];
      };
    };
}
