# nixos-config

My personal NixOS and Home Manager configurations for my ThinkPad T480, Raspberry Pi 4 homelab, and Ubuntu work machine.

The flake targets NixOS 26.11 and Home Manager 26.11, with dependencies pinned in `flake.lock`.

## Configurations

| Flake output | Architecture | Purpose |
| --- | --- | --- |
| `nixosConfigurations.nixos-thinkpad` | `x86_64-linux` | ThinkPad T480 system configuration |
| `nixosConfigurations.homelab` | `aarch64-linux` | Raspberry Pi 4 homelab server |
| `homeConfigurations.julien` | `x86_64-linux` | Personal desktop and development environment |
| `homeConfigurations.julien-ubuntu` | `x86_64-linux` | Ubuntu work environment |

## Structure

```text
.
├── flake.nix             # Flake inputs and configuration outputs
├── flake.lock            # Pinned input versions
├── hosts/
│   ├── thinkpad-t480/    # Personal laptop and hardware configuration
│   └── homelab/          # Raspberry Pi 4 and SD card image configuration
├── modules/
│   ├── system/          # Shared NixOS modules
│   └── user/            # Shared Home Manager modules and desktop assets
│       └── terminal/    # Kitty, Zsh, Oh My Posh and Fastfetch
└── users/
    ├── julien/          # Personal Home Manager configuration
    └── julien-ubuntu/   # Ubuntu Home Manager configuration
```

## Usage

Run these commands from the repository directory.

```bash
cd ~/.dotfiles
```

### ThinkPad T480

Apply the system configuration and Home Manager configuration separately.

```bash
sudo nixos-rebuild switch --flake .#nixos-thinkpad
home-manager switch --flake .#julien
```

The desktop uses Hyprland, Waybar, Walker, Hyprlock, Hyprpaper, SwayNotificationCenter, and the Catppuccin Frappé theme. Zen Browser is configured with Bitwarden, uBlock Origin, and pinned essentials for YouTube, GitHub, ChatGPT, and Claude.

Close Zen Browser before applying Home Manager changes to its pins or other profile settings.

### Homelab

Build the Raspberry Pi 4 SD card image from the ThinkPad, which supports `aarch64-linux` emulation.

```bash
nix build .#nixosConfigurations.homelab.config.system.build.sdImage
```

The `result` symlink points to the compressed SD card image. The server uses a minimal NixOS configuration with SSH key authentication, Tailscale, and automatic Nix garbage collection.

Once the server is reachable over SSH, deploy updates from the laptop (assuming `homelab` resolves to its address).

```bash
nixos-rebuild switch --flake .#homelab --target-host julien@homelab --sudo
```

### Updating flake inputs

Update all dependencies, or update a specific input.

```bash
nix flake update
nix flake update home-manager
```

Reapply the relevant configurations after updating the lock file. Keep the existing `system.stateVersion` and `home.stateVersion` values unless a deliberate state migration is needed.

## Ubuntu setup

Use Nix and Home Manager to configure the shell and development environment on an existing Ubuntu installation.

### Install Nix and enable flakes

```bash
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
mkdir -p ~/.config/nix
echo "experimental-features = nix-command flakes" >> ~/.config/nix/nix.conf
```

Open a new terminal after installing Nix.

### Clone the repository

On a fresh machine, HTTPS is convenient before SSH and Git are configured by Home Manager.

```bash
sudo apt install git
git clone https://github.com/JulOuellet/nixos-config.git ~/.dotfiles
cd ~/.dotfiles
```

### Apply Home Manager

For the initial activation, use the matching Home Manager release.

```bash
nix run github:nix-community/home-manager/release-26.11 -- switch --flake .#julien-ubuntu
```

Subsequent updates use the installed Home Manager command.

```bash
home-manager switch --flake .#julien-ubuntu
```

The Ubuntu configuration enables generic Linux support and nixGL for Nix-installed graphical applications. Keep the NVIDIA driver version (`nvidiaVersion`) and matching hash (`nvidiaHash`) in `users/julien-ubuntu/home.nix` synchronized with the system's installed driver.

### Set Zsh as the login shell

```bash
command -v zsh | sudo tee -a /etc/shells
chsh -s "$(command -v zsh)"
```

Log out and back in to use the new login shell.

## Shared development environment

Both Home Manager profiles configure Zsh, Oh My Posh, Kitty, Git, GitHub CLI, Neovim, direnv, btop, and zk. Both also install Claude Code and Herdr. The personal profile additionally installs Codex and pi-coding-agent, while the Ubuntu profile includes Pulumi and mise shell integration.

Neovim uses the [nvim-config](https://github.com/JulOuellet/nvim-config) flake for its configuration and dependencies. If `~/.nvim/nvim-config` exists, Home Manager links to that local checkout so changes can be developed without rebuilding the configuration.
