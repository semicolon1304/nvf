{ pkgs, lib, ... }:
{
  
  vim = {
    globals.mapleader = " ";
    keymaps = [
      {
        key="<leader>pv";
        mode = "n";
        action = ":NvimTreeToggle";
      }
    ];
    telescope.mappings = {
      
    };

  };


}
