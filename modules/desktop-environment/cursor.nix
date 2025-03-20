{ config, pkgs, lxlib, ... } @ args:

{
	home.file.".local/share/icons/hyprcursor-bibata-modern-classic".source = pkgs.fetchzip { 
		url = "file://${lxlib.fromRoot /resources/cursors/hyprcursor-bibata-modern-classic.tar.gz}";
		sha256 = "sha256-8BkQuBVrV/QAy7whD3zQPFwJKXJ7YgLdDcqFDg/zJQA=";
	};

	gtk = {
		enable = true;

		cursorTheme = {
			package = pkgs.bibata-cursors;
			name = "Bibata-Modern-Classic";
			size = 24;
		};
	};
}