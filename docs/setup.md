# セットアップ手順

## 前提条件

- macOS (推奨)
- Git
- Homebrew (オプション)

## インストール手順

### 1. リポジトリのクローン

```bash
git clone <your-repo-url>
cd settings
```

### 2. インストールスクリプトの実行

```bash
./scripts/install.sh
```

このスクリプトは以下の処理を行います：

- 既存の設定ファイルをバックアップ
- dotfiles をホームディレクトリにシンボリックリンクで配置
- アプリケーション設定を適切な場所に配置

### 3. シェルの再起動

```bash
source ~/.zshrc
```

## 設定ファイルの追加

### dotfiles の追加

1. `dotfiles/` ディレクトリに設定ファイルを配置
2. ファイル名は `.` で始める (例: `.zshrc`, `.vimrc`)
3. インストールスクリプトを再実行

### アプリケーション設定の追加

1. `configs/` ディレクトリに適切なサブディレクトリを作成
2. 設定ファイルを配置
3. `scripts/install.sh` にインストール処理を追加

## トラブルシューティング

### バックアップの復元

インストール時に作成されたバックアップから復元できます：

```bash
# バックアップディレクトリを確認
ls -la ~/.settings_backup_*

# 特定のファイルを復元
cp ~/.settings_backup_YYYYMMDD_HHMMSS/.zshrc ~/.zshrc
```

### シンボリックリンクの確認

```bash
# リンクされているファイルを確認
ls -la ~ | grep "^l"

# 特定のファイルのリンク先を確認
ls -la ~/.zshrc
``` 