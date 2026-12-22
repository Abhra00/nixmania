{config, ...}: {
  flake.modules.nixos.VM-100-machine = {pkgs, ...}: {
    system.stateVersion = "26.05";
    users.defaultUserShell = pkgs.fish;
    imports =
      (with config.flake.modules.nixos; [
        # desktop
        desktop_sound
        desktop_xkb
        display-manager_lightdm
        window-manager_oxwm

        # desktop/theming/*
        theming_defaults
        theming_extended-palette
        theming_fonts
        theming_launcher-logo
        theming_stylix
        theming_system-fonts
        theming_targets

        # features/*
        feature_nix-ld

        # programs/cli/*
        cli_bat
        cli_btop
        cli_comma
        cli_delta
        cli_devenv
        cli_dfetch
        cli_direnv
        cli_drift
        cli_eza
        cli_fastfetch
        cli_fd
        cli_fzf
        cli_gh
        cli_git
        cli_impala
        cli_lazygit
        cli_nh
        cli_nix-index
        cli_nix-search-tv
        cli_packages
        cli_persist-doctor
        cli_prune-logs
        cli_ripgrep
        cli_tmux
        cli_vivid
        cli_yazi
        cli_zoxide

        # programs/editor/*
        editor_neovim

        # programs/gui/*
        gui_ghostty
        gui_mpv
        gui_nautilus
        gui_packages
        gui_rofi
        gui_zathura
        gui_zen

        # services/*
        service_dunst
        service_gh-keyring-seed
        service_gnome-keyring
        service_gpg
        service_gvfs
        service_spice-vdagent
        service_ssh
        service_sshd
        service_xrandr

        # shell/*
        shell_aliases
        shell_bash
        shell_fish

        # storage
        storage_zfs-rollback
      ])
      ++ [
        ./_vm_configuration.nix
      ];
  };
}
