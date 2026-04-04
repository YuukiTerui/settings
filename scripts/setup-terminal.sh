#!/bin/bash

# ==============================================================================
# Mac Standard Terminal + fish + Starship + Zellij Setup Script
# ==============================================================================

set -e

echo "🚀 Starting setup for standard Terminal.app..."

# 1. Homebrew のインストール（未インストールの場合）
if ! command -v brew &> /dev/null; then
    echo "📦 Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL [https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh](https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh))"
    echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
    eval "$(/opt/homebrew/bin/brew shellenv)"
else
    echo "✅ Homebrew is already installed. Updating..."
    brew update
fi

# 2. 必要なツールのインストール
echo "📦 Installing packages (fish, starship, zellij, bat)..."
brew install fish starship zellij bat || true

# 3. Nerd Fonts のインストール（プロンプトのアイコン表示に必須）
if ! brew list --cask font-ubuntu-mono-nerd-font &>/dev/null; then
    echo "🔤 Installing Nerd Fonts..."
    brew tap homebrew/cask-fonts
    brew install --cask font-ubuntu-mono-nerd-font
fi

# 4. 設定ディレクトリの作成
mkdir -p ~/.config/fish ~/.config/zellij/layouts

# 5. Starship 設定 (fishの見た目をリッチにする)
echo "⚙️ Configuring Starship..."
cat <<'EOF' > ~/.config/starship.toml
add_newline = false
format = """
$directory\
$git_branch\
$git_status\
$nodejs\
$rust\
$golang\
\n$character"""

[character]
success_symbol = "[❯](bold green)"
error_symbol = "[❯](bold red)"
EOF

# 6. Zellij レイアウト設定 (シンプルな1画面からスタート)
echo "⚙️ Configuring Zellij..."
cat <<'EOF' > ~/.config/zellij/layouts/default.kdl
layout {
    pane
    pane size=1 borderless=true {
        plugin location="zellij:compact-bar"
    }
}
EOF

# 7. fish の設定 (Zellijの自動起動を含む)
echo "⚙️ Configuring fish shell..."
cat <<'EOF' > ~/.config/fish/config.fish
# Homebrewのパス設定を先に行う（Zellijなどのコマンドを見つけるため）
fish_add_path /opt/homebrew/bin /usr/local/bin

if status is-interactive
    # Starshipの初期化
    starship init fish | source

    # Zellij auto-start (ターミナル起動時にZellijを自動で立ち上げる)
    if not set -q ZELLIJ
        if type -q zellij
            zellij
        end
    end

    alias cat='bat'
end
EOF

# 8. デフォルトシェルを fish に変更
if [[ "$SHELL" != "$(which fish)" ]]; then
    echo "🔄 Changing default shell to fish..."
    sudo sh -c "echo $(which fish) >> /etc/shells"
    chsh -s $(which fish)
fi

echo "✨ Setup complete! 次は『ターミナル.app』のフォント設定を行ってください。"
