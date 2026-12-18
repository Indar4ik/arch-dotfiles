# Копирует системные конфиги в репозиторий
# Запускается из любой папки
# Отсутствующие в системе конфиги просто пропускаются
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}"

# sync_dir <src> <dst> [rsync flags...] — зеркалирует папку без мусора
sync_dir() {
  local src="$1" dst="$2"; shift 2
  if [[ -d "$src" ]]; then
    mkdir -p "$dst"
    rsync -a --delete --exclude '*.bak' --exclude '__pycache__/' "$@" "$src/" "$dst/"
    echo "  + $src"
  else
    echo "  - $src (нет, пропущено)"
  fi
}

# sync_file <src> <dst>
sync_file() {
  local src="$1" dst="$2"
  if [[ -f "$src" ]]; then
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
    echo "  + $src"
  else
    echo "  - $src (нет, пропущено)"
  fi
}

echo "autofetch:"

sync_dir  "$CONFIG_DIR/kitty"     .config/kitty
sync_dir  "$CONFIG_DIR/alacritty" .config/alacritty
sync_file "$HOME/.bashrc"         .bashrc
sync_file "$HOME/.zshrc"          .zshrc
sync_file "$HOME/.p10k.zsh"       .p10k.zsh
sync_dir  "$CONFIG_DIR/fish"      .config/fish
sync_file "$HOME/.vimrc"          .vimrc
sync_file "$HOME/.clang-format"   .clang-format
sync_dir  "$CONFIG_DIR/clangd"    .config/clangd
sync_dir  "$CONFIG_DIR/nvim"      .config/nvim

sync_dir  "$CONFIG_DIR/systemd"   .config/systemd
sync_dir  "$CONFIG_DIR/fastfetch" .config/fastfetch
sync_dir  "$CONFIG_DIR/bat"        .config/bat
sync_dir  "$CONFIG_DIR/btop"      .config/btop
sync_dir  "$CONFIG_DIR/tmux"      .config/tmux
sync_dir  "$CONFIG_DIR/rofi"      .config/rofi
sync_dir  "$CONFIG_DIR/cava"      .config/cava
sync_dir  "$CONFIG_DIR/yazi"      .config/yazi
sync_dir  "$CONFIG_DIR/elio"      .config/elio
sync_dir  "$CONFIG_DIR/lazygit"   .config/lazygit

sync_file "$STATE_DIR/noctalia/settings.toml"  .local/state/noctalia/settings.toml
sync_dir  "$CONFIG_DIR/noctalia"               .config/noctalia
sync_file "$CONFIG_DIR/gtk-3.0/gtk.css"        .config/gtk-3.0/gtk.css
sync_file "$CONFIG_DIR/gtk-4.0/gtk.css"        .config/gtk-4.0/gtk.css

sync_dir  "$CONFIG_DIR/hypr"    .config/hypr
sync_dir  "$CONFIG_DIR/niri"    .config/niri

sync_dir  "$HOME/Изображения/Wallpapers" Wallpapers
