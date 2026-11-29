{
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    hjem = {
      type = "github";
      owner = "feel-co";
      repo = "hjem";
      group = "core";
    };

    hjem-rum = {
      type = "github";
      owner = "snugnug";
      repo = "hjem-rum";
      group = "core";
    };
    # keep-sorted end
  };
}
