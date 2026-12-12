{
  pkgs,
  config,
  pkgs-local,
  stateVersion,
  ...
}:
{
  midugh.nvim.enable = true;
  midugh.zsh = {
    enable = true;
    useLsd = true;

    completions = {
      "kubectl".command = "source <(kubectl completion zsh)";
      "docker".command = "source <(docker completion zsh)";
      "talosctl".command = "source <(talosctl completion zsh)";
      "gh".command = "source <(gh completion -s zsh)";
    };
    extraScripts = [
      ''
        function awsctx() { 
            export AWS_PROFILE="$(aws configure list-profiles | fzf)" 
            echo "Switched to profile ""$AWS_PROFILE""." 
        }
      ''
    ];
  };

  systemd.user.sessionVariables = config.home.sessionVariables;

  midugh.sway = {
    enable = true;
    enableNetworkManager = true;
    inactivityLockTime = null;

    screenshot.package = pkgs-local.screenshot;
  };

  wayland.windowManager.sway.config.input."1739:52653:CUST0001:00_06CB:CDAD_Touchpad" = {
    tap = "enabled";
    dwt = "enabled";
    middle_emulation = "enabled";
  };

  midugh.git = {
    enable = true;
    editor = "nvim";
    username = "m1dugh";
    email = "romain.le-miere@epita.fr";
  };

  home = {
    inherit stateVersion;

    pointerCursor = {
      enable = true;
      sway.enable = true;
      gtk.enable = true;
      name = "Apple-Cursor";
      package = pkgs.apple-cursor;
    };

    packages = (
      with pkgs;
      [
        krb5
        sshfs

        keeweb

        poetry
        uv

        # LspServer
        rust-analyzer
        clang-tools

        discord
        # teams
        slack

        brave

        imagemagick

        kubelogin-oidc
        grim
      ]
    );
  };

  services.ssh-agent.enable = true;
  programs.home-manager.enable = true;
}
