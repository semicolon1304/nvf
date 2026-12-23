{ pkgs, lib, ... }:
{
  vim = {
    telescope.enable = true;
    treesitter.enable = true;
    autocomplete.nvim-cmp.enable = true;
    statusline.lualine.enable = true;
    filetree.nvimTree.enable = true;
    binds.cheatsheet.enable = true;
  };
}
