# ⚙️ macOS設定管理ガイド: `defaults`コマンド

`defaults`コマンドは、macOSのシステムおよびアプリケーションの\*\*ユーザー設定（プリファレンス）\*\*を読み書きするためのコマンドラインツールです。これらの設定は通常、`~/Library/Preferences`フォルダ内のProperty List（`.plist`）ファイルに保存されています。

## 🚀 1. `defaults`の基本

`defaults`は、特定の**ドメイン**内の設定（**キー**と**値**のペア）を操作します。

| 用語 | 意味 | 例 |
| :--- | :--- | :--- |
| **ドメイン (Domain)** | 設定ファイルを特定する識別子（通常はバンドルID）。 | `com.apple.finder` (Finder) |
| **キー (Key)** | 設定項目（プリファレンス名）。 | `AppleShowAllFiles` (不可視ファイルを表示する設定) |
| **値 (Value)** | 設定内容。 | `true` または `1` |

-----

## 🧐 2. 設定の読み込み (Read)

特定の設定の現在の値を確認します。

### 構文

```bash
defaults read [ドメイン名] [キー名]
```

### 使用例

#### 例 1: Finderの設定（不可視ファイルを表示）を読み込む

```bash
defaults read com.apple.finder AppleShowAllFiles
```

#### 例 2: 特定のアプリケーションのすべての設定を読み込む

キー名を省略すると、そのドメイン内のすべて設定をProperty List形式で表示します。

```bash
defaults read com.apple.dock
```

#### 例 3: グローバル設定（システム全体の設定）を読み込む

`NSGlobalDomain`はシステム全体に適用される設定のドメインです。

```bash
defaults read NSGlobalDomain AppleInterfaceStyle
```

-----

## ✏️ 3. 設定の書き込み (Write)

設定の値を変更します。

### 構文

```bash
defaults write [ドメイン名] [キー名] [タイプ] [値]
```

| タイプ (Type) | 意味 | 例 |
| :--- | :--- | :--- |
| `-string` | 文字列 | `"Hello World"` |
| `-bool` | 真偽値 (ON/OFF) | `true` または `false` |
| `-int` | 整数 | `5` |
| `-float` | 浮動小数点数 | `0.5` |
| `-array` | 配列（要素をスペース区切りで記述） | `element1 element2` |

### 使用例

#### 例 1: Finderで不可視ファイルを表示するように設定する

`1` (`true`) に設定すると表示されます。

```bash
defaults write com.apple.finder AppleShowAllFiles -bool true
```

**📌 注意:** この設定を適用するには、Finderを再起動する必要があります。

#### 例 2: Dockに表示されるアプリをアニメーションなしで即座に隠す

```bash
defaults write com.apple.dock autohide-delay -float 0
```

**📌 注意:** この設定を適用するには、Dockを再起動する必要があります。

-----

## 🗑️ 4. 設定の削除 (Delete)

特定の設定（キー）を削除し、デフォルトの状態に戻します。

### 構文

```bash
defaults delete [ドメイン名] [キー名]
```

### 使用例

#### 例: Finderで不可視ファイルを表示する設定を削除し、デフォルトに戻す

```bash
defaults delete com.apple.finder AppleShowAllFiles
```

-----

## 🔄 5. 変更を反映させる

ほとんどのアプリケーションは、`defaults write`で変更を加えた直後には設定を読み込み直しません。設定を即座に反映させるには、対象のアプリケーションまたはその関連プロセスを**再起動**する必要があります。

### アプリケーションを再起動する

通常はアプリケーションを終了して開き直すだけでOKです。

### Finder/Dockなどのシステムプロセスを再起動する（強制終了）

シェルから行うには、`killall`コマンドが便利です。

```bash
# Finderを再起動する
killall Finder
```

```bash
# Dockを再起動する
killall Dock
```

-----

## ⚠️ 注意事項

  * **誤った設定変更によるリスク:** `defaults`コマンドはシステム設定を直接操作します。不適切な値を書き込んだり、重要な設定を削除したりすると、システムやアプリケーションの動作が不安定になる可能性があります。
  * **バックアップ:** 重要な設定を変更する前に、現在の値を`defaults read`で確認し、控えておくことを強く推奨します。
  * **サードパーティ製アプリ:** すべてのアプリケーションが`defaults`を使って設定を保存しているわけではありません。特に独自のデータベースなどを使用しているアプリケーションでは無効です。