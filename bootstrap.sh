#!/bin/bash

set -e

echo "🚀 Starting system bootstrap..."

# Detect Operating System
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "🍏 Detected macOS..."
    
    # Install Xcode Command Line Tools if not present
    if ! xcode-select -p &> /dev/null; then
        echo "Installing Xcode Command Line Tools..."
        xcode-select --install
        echo "Please restart this script after the Xcode tools installation finishes."
        exit 1
    fi

    # Install pip3/Ansible if not present
    if ! command -v ansible &> /dev/null; then
        echo "Installing Ansible via Python..."
        pip3 install --user ansible
    fi
    
    # Install Ansible community collection for Homebrew support
    ansible-galaxy collection install community.general

elif [[ -f /etc/fedora-release ]]; then
    echo "🌐 Detected Fedora..."
    echo "Installing Ansible and Git..."
    sudo dnf install -y ansible git
else
    echo "❌ Unsupported Operating System."
    exit 1
fi

# Run Ansible Playbook
echo "📦 Running Ansible Playbook..."
if [[ "$OSTYPE" == "darwin"* ]]; then
    ansible-playbook ansible/playbook.yml
else
    ansible-playbook ansible/playbook.yml --ask-become-pass
fi

# Apply Chezmoi Dotfiles
echo "✨ Applying dotfiles via Chezmoi..."
chezmoi apply

echo "✅ Bootstrap complete! Please restart your terminal."
