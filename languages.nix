{lib, ...}:
{
  vim = {
    lsp = {
      enable = true;
      inlayHints.enable = true;
    };

  languages = {
    enableTreesitter = true;
    enableFormat = true;
    rust.enable = true;
    python.enable = true;
    nix.enable = true;
    lua.enable = true;
  };
  };
}
