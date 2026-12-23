{ pkgs, nvf, ... }:
{
  imports = [
    ./plugins.nix
    ./remap.nix
  ];

  vim = {
    # Enable custom theming options
    theme.enable = true;
    theme.name = "rose-pine";
    theme.style = "moon";
    # ...
    opts.tabstop = 2;
  };


}
