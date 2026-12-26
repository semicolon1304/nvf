{ pkgs, lib, ... }:
{
  vim = {
    telescope.enable = true;
    treesitter.enable = true;
    autocomplete.nvim-cmp.enable = true;
    statusline.lualine.enable = true;
    binds.cheatsheet.enable = true;
    utility.oil-nvim = {
        enable = true;
        gitStatus.enable = true;
    };
    lazy.plugins = {
        "vim-tmux-navigator" = {
            package = pkgs.vimPlugins.vim-tmux-navigator;    
            cmd = [
                "TmuxNavigateLeft"
                "TmuxNavigateRight"
                "TmuxNavigateUp"
                "TmuxNavigateDown"
                "TmuxNavigatePrevious"
                "TmuxNavigateProcessList"
            ];
            keys = [
                {
                    key = "<c-h>";
                    action = "<cmd><C-U>TmuxNavigateLeft<cr>";
                    mode = ["n" "v" "c" "i"];
                }    
                {
                    key = "<c-j>";
                    action = "<cmd><C-U>TmuxNavigateDown<cr>";
                    mode = ["n" "v" "c" "i"];
                }
                {
                    key = "<c-k>";
                    action = "<cmd><C-U>TmuxNavigateUp<cr>";
                    mode = ["n" "v" "c" "i"];
                }
                {
                    key = "<c-l>";
                    action = "<cmd><C-U>TmuxNavigateRight<cr>";
                    mode = ["n" "v" "c" "i"];
                }
                {
                    key = "<c-\\>";
                    action = "<cmd><C-U>TmuxNavigatePrevious<cr>";
                    mode = ["n" "v" "c" "i"];
                }
            ];
        };
    };
  };
}
