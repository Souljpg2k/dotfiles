{
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        source = "nixos_small";
        padding = {
          top = 2;
        };
      };
      display = {
        separator = " ";
      };
      modules = [
        {
          type = "title";
        }
        {
          type = "os";
          key = "OS      ";
        }
        {
          type = "kernel";
          key = "KERNEL  ";
        }
        {
          type = "uptime";
          key = "UPTIME  ";
        }
        {
          type = "wm";
          key = "WM      ";
        }
        {
          type = "shell";
          key = "SHELL   ";
        }
        {
          type = "terminal";
          key = "TERMINAL";
        }
        {
          type = "disk";
          key = "DISK    ";
        }
        {
          type = "cpu";
          key = "CPU     ";
        }
        {
          type = "gpu";
          key = "GPU     ";
        }
        {
          type = "memory";
          key = "MEMORY  ";
        }
      ];
    };
  };
}
