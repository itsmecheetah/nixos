 { config, pkgs, lib, ... }:

{
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
		boot.loader.systemd-boot.configurationLimit = 5;
		#boot.loader.systemd-boot.enable = lib.mkForce false;

		/*boot.lanzaboote = {
			enable = false;
			pkiBundle = "/var/lib/sbctl";
		};*/

    networking.networkmanager.enable = true;
    networking.nftables.enable = true;
    networking.firewall.allowedTCPPorts = [ 22 ];

    time.timeZone = "America/Los_Angeles";

    i18n.defaultLocale = "en_US.UTF-8";
    i18n.extraLocaleSettings = {
        LC_ADDRESS = "en_US.UTF-8";
        LC_IDENTIFICATION = "en_US.UTF-8";
        LC_MEASUREMENT = "en_US.UTF-8";
        LC_MONETARY = "en_US.UTF-8";
        LC_NAME = "en_US.UTF-8";
        LC_NUMERIC = "en_US.UTF-8";
        LC_PAPER = "en_US.UTF-8";
        LC_TELEPHONE = "en_US.UTF-8";
        LC_TIME = "en_US.UTF-8";
    };

    services.flatpak.enable = true;

		services.usbmuxd.enable = true;

		services.avahi = {
			enable = true;
			nssmdns4 = true;
		};

    # Plasma
    # services.displayManager.sddm.enable = true;
    # services.desktopManager.plasma6.enable = true;

    programs.hyprland = {
        enable = false;
        xwayland.enable = true;
    };

		programs.xwayland.enable = true;
		
		programs.nix-ld.enable = true;

    services.keyd = {
        enable = true;

        keyboards.default = {
            ids = [ "*" ];

            settings.main = {
                capslock = "leftmeta";
                leftmeta = "capslock";
            };
        };
    };

    services.gnome.gnome-keyring.enable = true;
    security.pam.services.sddm.enableGnomeKeyring = true;

		services.pcscd.enable = true;
		programs.gnupg.agent = {
			enable = true;
		};

    services.printing.enable = true;

    services.openssh.enable = true;

    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        #jack.enable = true;
    };
		services.upower.enable = true;

    users.users."orangecheetah" = {
        isNormalUser = true;
        description = "orangecheetah";
        extraGroups = [ "networkmanager" "wheel" ];
    };

    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    nixpkgs.config.allowUnfree = true;

    programs.firefox.enable = true;

    programs.steam = {
        enable = true;
        extraCompatPackages = [ pkgs.proton-ge-bin ];
    };

		programs.zoom-us.enable = true;

    programs.gamescope.enable = true;

    xdg.portal = {
			enable = true;
			wlr.enable = true;
			wlr.settings.screencast = {
				chooser_type = "dmenu";
				chooser_cmd = ''${pkgs.tofi}/bin/tofi --prompt-text="Share screen: "'';
			};
			extraPortals = [ 
				#pkgs.xdg-desktop-portal-hyprland
				pkgs.xdg-desktop-portal-gtk
			];
			config = {
				common.default = [ "gtk" ];
				hyprland.default = [ "hyprland" "gtk" ];
				mango.default = [ "wlr" "gtk" ];
			};
    };

    environment.systemPackages = with pkgs; [
			usbutils
			libimobiledevice
		nuget
		pinentry-curses
        pulseaudio
        mpv
	rustPlatform.rustLibSrc
        rustup
	rustc
        egl-wayland
        qt5.qtwayland
        qt6.qtwayland
        noto-fonts
	unimatrix
	home-manager
        btop
	cursor-clip
	unzip
	ungoogled-chromium
	lunar-client
	grim
	slurp
	davinci-resolve
	libnotify
	sbctl
	hyprpicker
	xdg-desktop-portal
	xdg-desktop-portal-wlr
			(with dotnetCorePackages; combinePackages [
				sdk_8_0
				sdk_9_0
				sdk_10_0
				sdk_11_0
			])
    ];

		virtualisation.virtualbox.host.enable = true;

    environment.variables = {
	EDITOR = "neovide";
	VISUAL = "neovide";
    };

    fonts.packages = with pkgs; [
	nerd-fonts.mononoki
	noto-fonts-color-emoji
    ];

    programs.appimage = {
        enable = true;
        package = pkgs.appimage-run.override {
            extraPkgs = pkgs: with pkgs; [
                libxshmfence
                libxkbfile
                nss
                atk
                gtk3
                alsa-lib
                libX11
                libXi
                libXau
            ];
        };
    };

    programs.dconf.enable = true;
    programs.gamemode.enable = true;

    system.stateVersion = "26.05";
}
