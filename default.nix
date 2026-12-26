{ pkgs, nvf, ... }:
{
  imports = [
    ./plugins.nix
    ./remap.nix
    ./languages.nix
  ];

  vim = {
    # Enable custom theming options
    theme.enable = true;
    theme.name = "rose-pine";
    theme.style = "moon";
    # ...
    opts = {
        shiftwidth = 4;              
        tabstop = 4;
        autoindent = false; # This doesn't fix the double indent problem?

    };

    autocmds = [
        {
            event = ["VimEnter"];
            enable = true;
            command = "silent! execute \"![ $TERM_PROGRAM = tmux ] && tmux split-window -h && tmux resize-pane -R 25 && tmux select-pane -L\" | redraw!";
            
            
        }
        
        {
            event = ["VimLeave"];
            enable = true;
            command = "![ $TERM_PROGRAM = tmux ] && tmux select-pane -R && tmux kill-pane";
        }
    ];


  };
}
