{lib, ...}:
{
  vim.lsp.enable = true;
  vim.languages = {
    rust.enable = true;
    python.enable = true;
    nix.enable = true;
    lua.enable = true;
  };
}
