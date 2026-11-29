{
  outputs = args: import ./default.nix args;

  nixConfig = {
    accept-flake-config = true;
    extra-experimental-features = [
      "flakes"
      "nix-command"
      "pipe-operators"
    ];
    warn-dirty = false;
  };
}
