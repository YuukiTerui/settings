#!/bin/bash

# Settings Repository Install Script
# このスクリプトは設定ファイルをホームディレクトリにシンボリックリンクで配置します

set -e

# スクリプトのディレクトリを取得
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"

echo "🚀 Settings Repository のインストールを開始します..."

# バックアップディレクトリを作成
BACKUP_DIR="$HOME/.settings_backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

echo "📁 バックアップディレクトリ: $BACKUP_DIR"

# dotfiles をインストール
install_dotfiles() {
    local dotfiles_dir="$REPO_ROOT/dotfiles"
    
    if [ -d "$dotfiles_dir" ]; then
        echo "📝 dotfiles をインストール中..."
        
        for file in "$dotfiles_dir"/.*; do
            if [ -f "$file" ]; then
                local filename=$(basename "$file")
                local target="$HOME/$filename"
                
                # 既存ファイルのバックアップ
                if [ -f "$target" ] || [ -L "$target" ]; then
                    echo "  📦 $filename をバックアップ中..."
                    mv "$target" "$BACKUP_DIR/"
                fi
                
                # シンボリックリンクを作成
                echo "  🔗 $filename をリンク中..."
                ln -sf "$file" "$target"
            fi
        done
    fi
}

# configs をインストール
install_configs() {
    local configs_dir="$REPO_ROOT/configs"
    
    if [ -d "$configs_dir" ]; then
        echo "⚙️  アプリケーション設定をインストール中..."
        
        # VSCode設定
        if [ -d "$configs_dir/vscode" ]; then
            local vscode_dir="$HOME/Library/Application Support/Code/User"
            if [ -d "$vscode_dir" ]; then
                echo "  📝 VSCode設定をインストール中..."
                for file in "$configs_dir/vscode"/*; do
                    if [ -f "$file" ]; then
                        local filename=$(basename "$file")
                        local target="$vscode_dir/$filename"
                        
                        if [ -f "$target" ]; then
                            mv "$target" "$BACKUP_DIR/"
                        fi
                        ln -sf "$file" "$target"
                    fi
                done
            fi
        fi
        
        # iTerm2設定
        if [ -d "$configs_dir/iterm2" ]; then
            echo "  🖥️  iTerm2設定をインストール中..."
            for file in "$configs_dir/iterm2"/*; do
                if [ -f "$file" ]; then
                    local filename=$(basename "$file")
                    local target="$HOME/Library/Preferences/$filename"
                    
                    if [ -f "$target" ]; then
                        mv "$target" "$BACKUP_DIR/"
                    fi
                    ln -sf "$file" "$target"
                fi
            done
        fi
    fi
}

# メイン処理
main() {
    install_dotfiles
    install_configs
    
    echo "✅ インストールが完了しました！"
    echo "📦 バックアップは $BACKUP_DIR に保存されています"
    echo ""
    echo "次のコマンドでシェルを再起動してください:"
    echo "  source ~/.zshrc"
}

main "$@" 