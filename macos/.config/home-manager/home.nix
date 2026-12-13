# home-manager switch --flake ~/.config/home-manager/#inter
{pkgs, ...}: 
{
    home.username = "inter";
    home.homeDirectory = "/Users/inter";    
    home.stateVersion = "24.11"; # Comment out for error with "latest" version
    programs = {
        home-manager.enable = true;
        direnv = {
          enable = true;
          nix-direnv.enable = true;
        };
    };
    home.packages = [
        pkgs.neovim
        pkgs.cowsay
	    pkgs.tmux
	    pkgs.zellij
	    pkgs.fish
	    pkgs.yazi
	    pkgs.atuin
	    pkgs.gh
	    pkgs.stow
	    pkgs.fzf
        pkgs.fd
        pkgs.grip-grab
        pkgs.nodejs_24
        (pkgs.python313.withPackages (python-pkgs: [
            python-pkgs.pip
            python-pkgs.psycopg2
            python-pkgs.icecream
            python-pkgs.pytest
            python-pkgs.pytest-cov
            python-pkgs.numpy
            python-pkgs.pyyaml
        ]))
        pkgs.fastfetch
        pkgs.btop
        pkgs.ripgrep
        pkgs.nerd-fonts.monaspace
        pkgs.nerd-fonts.jetbrains-mono
        pkgs.dotacat
        pkgs.cargo
        pkgs.cmatrix
        pkgs.act
        pkgs.gnused
        pkgs.jira-cli-go
        pkgs.postgresql
        pkgs.terragrunt
        pkgs.terraform
        pkgs.bat
        pkgs.maven
        pkgs.jdk
        pkgs.starship
        pkgs.inetutils
        pkgs.sshpass
        pkgs.gnupg
        pkgs.gpg-tui
        pkgs.cloc
        pkgs.lazygit
        pkgs.podman-compose
        pkgs.go
        pkgs.wget
        pkgs.zoxide
        pkgs.texliveFull
        pkgs.live-server
        pkgs.google-cloud-sql-proxy
        pkgs.docker-credential-helpers
        pkgs.pkg-config
        #pkgs.toybox
        pkgs.patch
        pkgs.bear
        pkgs.ncdu
        pkgs.ollama
        pkgs.github-copilot-cli
        pkgs.opencode
        pkgs.tealdeer
        pkgs.parallel
        pkgs.kubectl
        pkgs.k9s
        pkgs.imagemagick
        pkgs.delta
        pkgs.aerospace
        pkgs.watchexec
        pkgs.watch
        pkgs.jankyborders
        pkgs.uv
        pkgs.spotify
        pkgs.mongosh
        pkgs.tree-sitter
        pkgs.bun
        pkgs.trufflehog
        pkgs.llama-cpp
        #(pkgs.callPackage ./llama-cpp.nix { })
        pkgs.mysql84
        pkgs.just
        pkgs.kind
        pkgs.argocd
        pkgs.pspg
        pkgs.helm-ls
        pkgs.skopeo
        pkgs.vault
        pkgs.pass
        pkgs.awscli2
        #pkgs.minio-client
        pkgs.rclone
        pkgs.puppet-lint
        pkgs.yq
        pkgs.trivy
    ];
}
