# 🚀 macOSカスタマイズコマンド集 (`defaults write` & `killall`)

ここでは、macOSの隠れた設定をターミナルから変更するための`defaults write`コマンドを、設定の**適用**に必要なプロセス再起動コマンド（`killall`）とセットで紹介します。

## 1\. スクリーンショット関連の設定

スクリーンショットに関する動作や保存形式を変更するコマンドです。

### コマンド一覧

| 目的 | コマンド（コピーして実行） |
| :--- | :--- |
| **ファイル名を変更する** (例: `Screenshot_` に変更) | `defaults write com.apple.screencapture name "Screenshot_"` |
| **保存形式をJPGに変更する** (デフォルトはPNG) | `defaults write com.apple.screencapture type jpg` |
| **保存先を特定のフォルダに変更する** (例: `~/Pictures/Screenshots`) | `defaults write com.apple.screencapture location ~/Pictures/Screenshots` |
| **ウィンドウの影を無効にする** | `defaults write com.apple.screencapture disable-shadow -bool true` |
| **サムネイルの表示を有効にする** | `defaults write com.apple.screencapture show-thumbnail -bool true` |
| **ファイル名から日付を除外する** | `defaults write com.apple.screencapture include-date -bool false` |

### 設定の適用

これらの設定変更を反映するには、メニューバーを管理するプロセスを再起動します。

```bash
killall SystemUIServer
```

-----

## 2\. Dock関連の設定

Dockの表示速度やアイコン、機能に関する設定を変更するコマンドです。

### コマンド一覧

| 目的 | コマンド（コピーして実行） |
| :--- | :--- |
| **表示/非表示のアニメーション時間を短縮する** (例: 0.5秒) | `defaults write com.apple.dock autohide-time-modifier -float 0.5` |
| **表示/非表示の遅延時間をなくす** (瞬時に表示) | `defaults write com.apple.dock autohide-delay -float 0` |
| **最近使用したアプリを表示しない** | `defaults write com.apple.dock show-recents -bool false` |
| **アイコンサイズを変更する** (例: 36ピクセル) | `defaults write com.apple.dock tilesize -int 36` |
| **Dockを画面の左側に配置する** | `defaults write com.apple.dock orientation -string left` |
| **通知バッジ（赤い丸）を表示しない** | `defaults write com.apple.dock hide-notification-badges -bool true` |
| **拡大効果を有効にする** | `defaults write com.apple.dock magnification -bool true` |
| **拡大時のサイズを指定する** (例: 64ピクセル) | `defaults write com.apple.dock largesize -int 64` |

### 設定の適用

これらの設定変更を反映するには、Dockを再起動します。

```bash
killall Dock
```

-----

## 3\. Finder関連の設定

Finderの挙動や、ファイル表示に関する設定を変更するコマンドです。

### コマンド一覧

| 目的 | コマンド（コピーして実行） |
| :--- | :--- |
| **隠しファイルを表示する** (`.`で始まるファイル) | `defaults write com.apple.finder AppleShowAllFiles -bool true` |
| **すべてのファイル拡張子を表示する** | `defaults write NSGlobalDomain AppleShowAllExtensions -bool true` |
| **パスバーを表示する** (Finderウィンドウ下部) | `defaults write com.apple.finder ShowPathbar -bool true` |
| **ステータスバーを表示する** | `defaults write com.apple.finder ShowStatusBar -bool true` |
| **新しいウィンドウでホームディレクトリを開く** | `defaults write com.apple.finder NewWindowTarget -string "PfHm"` |
| **検索時に現在のフォルダをデフォルトにする** | `defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"` |
| **デスクトップアイコンを非表示にする** | `defaults write com.apple.finder CreateDesktop -bool false` |

### 設定の適用

これらの設定変更を反映するには、Finderを再起動します。

```bash
killall Finder
```

-----

## 4\. Safari関連の設定

Safariの隠れたメニューや動作に関する設定を変更するコマンドです。

### コマンド一覧

| 目的 | コマンド（コピーして実行） |
| :--- | :--- |
| **開発メニューを有効にする** | `defaults write com.apple.Safari IncludeDevelopMenu -bool true` |
| **デバッグメニューを有効にする** | `defaults write com.apple.Safari IncludeInternalDebugMenu -bool true` |
| **バックスペースキーで前のページに戻る機能を有効にする** | `defaults write com.apple.Safari com.apple.Safari.ContentPageGroupIdentifier.WebKit2BackspaceKeyNavigationEnabled -bool true` |
| **PDFをブラウザ内で開かずダウンロードする** | `defaults write com.apple.Safari WebKitOmitPDFSupport -bool true` |

### 設定の適用

これらの設定変更を反映するには、**Safariアプリケーション自体を再起動**する必要があります。

-----

## 5\. システム全般の設定 (グローバルドメイン)

macOS全体に影響を与える設定を変更するコマンドです。

### コマンド一覧

| 目的 | コマンド（コピーして実行） |
| :--- | :--- |
| **スクロールバーを常に表示する** | `defaults write NSGlobalDomain AppleShowScrollBars -string "Always"` |
| **「保存」ダイアログを自動的に展開する** | `defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true` |
| **「保存」ダイアログを自動的に展開する** (互換用2) | `defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true` |
| **アプリケーション終了時もウィンドウ状態を保持** | `defaults write NSGlobalDomain NSQuitAlwaysKeepsWindows -bool true` |
| **自動スペルチェックを無効にする** | `defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false` |
| **キーリピート速度を速くする** (例: `2`は高速) | `defaults write NSGlobalDomain KeyRepeat -int 2` |
| **キーリピートの初期遅延時間を短くする** (例: `15`は高速) | `defaults write NSGlobalDomain InitialKeyRepeat -int 15` |
| **スマート引用符と自動ダッシュを無効にする** (プログラミング向け) | `defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false` |
| **ハイフンの自動変換を無効にする** | `defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false` |
| **メニューバーを自動的に隠す** | `defaults write NSGlobalDomain _HIHideMenuBar -bool true` |

### 設定の適用

これらの設定の一部（スクロールバー、スペルチェックなど）は**アプリケーションの再起動**で反映されますが、メニューバーの設定は以下で反映できます。キーリピートの設定は**ログアウトまたは再起動**が必要です。

```bash
# メニューバーの設定変更を反映
killall SystemUIServer
```

-----

## 🗑️ 設定をリセットするコマンド

変更した設定をデフォルト値に戻すには、`defaults delete`コマンドを使用します。

### 構文

```bash
defaults delete [ドメイン名] [キー名]
```

### 使用例

| 目的 | コマンド（コピーして実行） |
| :--- | :--- |
| **Finderの隠しファイル表示設定を元に戻す** | `defaults delete com.apple.finder AppleShowAllFiles` |
| **Dockの最近使ったアプリ設定を元に戻す** | `defaults delete com.apple.dock show-recents` |
| **Dockの設定をすべてデフォルトに戻す** | `defaults delete com.apple.dock` |

### 設定の適用

`delete`コマンドを実行した後も、関連するプロセスを再起動する必要があります。

```bash
# Finder設定をリセットした場合
killall Finder
# Dock設定をリセットした場合
killall Dock
```