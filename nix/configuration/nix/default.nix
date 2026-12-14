{ pkgs, ... }:

{
  # NUR is provided by the flake overlay. Keep this module free of impure fetches.
  nixpkgs.config = {
    allowUnfree = true;
  };

  nix = {
    package = pkgs.nix;
    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      eval-cache = true;
      max-jobs = "auto";
      http-connections = 50;
      download-attempts = 3;
      connect-timeout = 5;
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 15d";
    };
  };
}
