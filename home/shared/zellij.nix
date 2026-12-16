{ pkgs, ... }:

{
  programs.zellij = {
    enable = true;
    enableZshIntegration = true;
    attachExistingSession = true;
    exitShellOnExit = true;
    settings = {
      default_layout = "main";
      default_mode = "locked";
      keybinds = {
        shared = {
          _children = [
            {
              bind = {
                _args = [ "Ctrl ." ];
                _children = [
                  {
                    LaunchOrFocusPlugin = {
                      _args = [ "room" ];
                      _children = [
                        {
                          in_place = true;
                          ignore_case = true;
                        }
                      ];
                    };
                  }
                ];
              };
            }
          ];
        };
      };
      session_serialization = false;
      show_startup_tips = false;
    };
    plugins = with pkgs.zellijPlugins; [
      room
    ];
    layouts = {
      main.layout._children = [
        {
          default_tab_template._children = [
            { children = { }; }
            {
              pane = {
                _props = {
                  size = 1;
                  borderless = true;
                };
                plugin._props.location = "status-bar";
              };
            }
          ];
        }
        {
          tab = {
            _props = {
              name = "Workspace";
            };
          };
        }
        {
          tab = {
            _props = {
              name = "Helix Editor";
            };
          };
        }
        {
          tab = {
            _props = {
              name = "AI Agent (pi)";
            };
          };
        }
        {
          tab = {
            _props = {
              name = "Remote Server";
            };
          };
        }
        {
          tab = {
            _props = {
              name = "Remote Server 2";
            };
          };
        }
        {
          tab = {
            _props = {
              name = "Remote Server 3";
            };
          };
        }
        {
          tab = {
            _props = {
              name = "Shell";
            };
          };
        }
        {
          tab = {
            _props = {
              name = "Shell 2";
            };
          };
        }
        {
          tab = {
            _props = {
              name = "Shell 3";
            };
          };
        }
      ];
    };
  };
}
