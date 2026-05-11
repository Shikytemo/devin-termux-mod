# Devin CLI Termux Mod

A one-liner install script to make [Devin CLI](https://devin.ai) work perfectly on Android via [Termux](https://termux.dev).

## The Problem
Devin CLI natively runs into an issue on Termux:
`No CA certificates were loaded from the system`
This happens because Termux stores CA certificates in `/data/data/com.termux/files/usr/etc/tls/cert.pem` instead of standard Linux paths like `/etc/ssl/certs`. 

## The Solution
This script:
1. Installs the official Devin CLI.
2. Installs `proot` to use `termux-chroot` which simulates a standard Linux file system.
3. Creates the necessary symlinks for CA certificates so Rust's `reqwest` (which Devin uses) can find them.
4. Adds aliases to your `~/.bashrc` and `~/.zshrc` so `devin` automatically runs under `termux-chroot`.

## Installation

Run this single command in your Termux:

```bash
curl -fsSL https://raw.githubusercontent.com/Shikytemo/devin-termux-mod/main/install.sh | bash
```

After installing, reload your shell:
```bash
source ~/.bashrc
# or source ~/.zshrc if you use zsh
```

Then you can login normally:
```bash
devin login
```