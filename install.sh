#!/bin/bash

# Simple installer for cscope-nvim
# This script symlinks the plugin to your Neovim configuration directory

PLUGIN_DIR=$(pwd)
NVIM_CONFIG_DIR="${HOME}/.config/nvim"
PLUGIN_TARGET_DIR="${NVIM_CONFIG_DIR}/pack/plugins/start/cscope-nvim"

echo "Installing cscope-nvim..."

# Ensure Neovim config directory exists
mkdir -p "${NVIM_CONFIG_DIR}"

# Create the package directory if it doesn't exist
mkdir -p "$(dirname "${PLUGIN_TARGET_DIR}")"

# Remove existing symlink if it exists
if [ -L "${PLUGIN_TARGET_DIR}" ]; then
    rm "${PLUGIN_TARGET_DIR}"
fi

# Create symlink
ln -s "${PLUGIN_DIR}" "${PLUGIN_TARGET_DIR}"

echo "Plugin symlinked to ${PLUGIN_TARGET_DIR}"
echo "Add 'require(\"cscope\").setup()' to your init.lua to finish installation."
echo "Done!"
