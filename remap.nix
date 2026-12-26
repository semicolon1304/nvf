{ pkgs, lib, ... }:
{
  
  vim = {
    globals.mapleader = " ";
    keymaps = [
        {
            key = "-";
            mode = "n";
            action = "<cmd>Oil<CR>";
            desc = "Open parent directory";
        } 
    ];
  };


}
