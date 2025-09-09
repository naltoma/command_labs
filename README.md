# Linux Command Learning Labs (for macOS users)

**Progressive Linux Command Learning Environment**  
**Version**: 1.1.0  

## 🎯 概要

Linux Command Learning Labsは、段階的にLinuxコマンドを学習できる実践的な教育環境です。19のステージを通じて、基本的なファイル操作から高度なシステム管理まで、実際の業務で使用するLinuxコマンドを体系的に習得できます。macOSでの実行を想定しています。

本プロジェクトは、[GitHub Spec Kit](https://github.com/github/spec-kit) + Claude Code (Sonnet 4) で作成しました。

### ✨ 特徴

- **段階的学習**: 初級→中級→上級の3段階構成
- **実践的演習**: 実際のファイル・ディレクトリを操作
- **隠されたフラグ**: 各ステージで適切なコマンドを実行してフラグを発見
- **自動検証**: グレーディングスクリプトによる進捗確認
- **学術的誠実性**: 暗号化により不正行為を防止
- **セッション管理**: 個別のセッションIDで進捗を管理

## 🚀 クイックスタート

### 1. 環境のセットアップ

```bash
# リポジトリをクローン
git clone <repository-url>
cd command_labs

# セットアップスクリプトを実行（セッションIDを指定）
./scripts/setup_linux_labs.sh your_session_id

# 学習環境に移動
cd labs
mkdir session
```

### 2. 学習の開始

```bash
# 最初のステージを開始
cd 01_ls_hidden
cat README.md

# フラグを発見したら
echo "発見したフラグのMD5ハッシュ" > ../session/01.txt

# 進捗を確認（ステージIDを省略すると全セッションログチェック）
../grade.sh 01
```

## 📚 学習ステージ

### 初級 (ステージ 1-6)
基本的なファイル操作とテキスト処理

| ステージ | コマンド | 学習内容 |
|---------|---------|----------|
| 01 | `ls -a` | 隠しファイルの発見 |
| 02 | `less`, `head` | テキストファイルの表示 |
| 03 | `less`, `tail` | 大ファイルのナビゲーション |
| 04 | `tr` | 基本的なテキスト変換 |
| 05 | `tr` | ROT13暗号の復号化 |
| 06 | `grep` | ファイル内検索 |

### 中級 (ステージ 7-12)
コマンド連携とシステム操作

| ステージ | コマンド | 学習内容 |
|---------|---------|----------|
| 07 | `grep -r` | 再帰的ディレクトリ検索 |
| 08 | パイプ (`|`) | コマンドの連携 |
| 09 | リダイレクト (`>`, `<`) | 入出力制御 |
| 10 | `chmod` | ファイル権限管理 |
| 11 | `ps` | プロセス管理 |
| 12 | `sort`, `cut` | データソート・整理 |

### 上級 (ステージ 13-19)
高度なテキスト処理とシステム管理

| ステージ | コマンド | 学習内容 |
|---------|---------|----------|
| 13 | `find` | 高度なファイル検索 |
| 14 | `sed` | ストリーム編集 |
| 15 | `awk` | パターンマッチング・データ処理 |
| 16 | `tar`, `gzip` | アーカイブとデータ圧縮 |
| 17 | `curl`, `wget` | ネットワークツール |
| 18 | `tail`, `head` | ログ解析 |
| 19 | `df`, `du` | システム情報取得 |

## 🔧 システム要件

### 必須環境
- **OS**: Linux, macOS, Windows (WSL)
- **Shell**: Bash 4.0+
- **コマンド**: 基本的なUNIXコマンド (`ls`, `cat`, `grep`, `find`, `sed`, `awk`, など)

### macOSでの注意事項
一部のLinux専用コマンドには代替手段を提示：
- `free` → `vm_stat` (メモリ情報)
- `lscpu` → `sysctl -n machdep.cpu.brand_string` (CPU情報)

## 📋 使用方法

### 基本的な学習フロー

1. **ステージ選択**: `cd XX_stage_name/`
2. **課題確認**: `cat README.md`
3. **コマンド実行**: 指示に従ってコマンドを実行
4. **フラグ発見**: 適切なコマンドでフラグを発見
5. **ハッシュ計算**: `echo -n "FLAG{...}" | md5`
6. **進捗保存**: `echo "ハッシュ値" > ../session/XX.txt`
7. **検証**: `../grade.sh XX`

### グレーディング

```bash
# 特定ステージの検証
./grade.sh 01

# 完了済み全ステージの検証
./grade.sh

# 詳細情報付き検証
./grade.sh --verbose --all

# ヘルプ
./grade.sh --help
```

## 🛠️ 高度な使用方法

### カスタムセッションの作成

```bash
# 強制上書きでセットアップ
./scripts/setup_linux_labs.sh my_session_id --force

# カスタムディレクトリでのセットアップ
./scripts/setup_linux_labs.sh my_session_id --lab-dir custom_labs
```

### デバッグとトラブルシューティング

```bash
# 詳細ログ付きセットアップ
./scripts/setup_linux_labs.sh my_session_id --verbose

# セットアップ状態の確認
./scripts/check-task-prerequisites.sh

# 特定ステージの再生成
./scripts/generators/stage_01_ls_hidden.sh my_session_id ./labs
```

## 📖 参考資料

### 学習サポート
- [sample_answers.md](./sample_answers.md): 各ステージの回答例
- [CLAUDE.md](./CLAUDE.md): 開発者向けドキュメント
- 各ステージの`README.md`: 詳細な学習ガイド

## 🔒 学術的誠実性

### 暗号化システム
- ステージ3以降のフラグは MD5 ハッシュで暗号化
- 単純な`grep`検索では発見不可能（でないこともある）
- 適切なコマンド実行が必要

### 不正行為の防止
- セッションIDによる個別化
- コマンド実行の検証が必要
- ショートカット手法の無効化

## 🤝 貢献とサポート

### 開発者向け情報
新しいステージの追加や修正については [CLAUDE.md](./CLAUDE.md) を参照してください。

## 📊 学習成果の測定

### 進捗確認方法
```bash
# 現在の完了状況
./grade.sh --all

# 学習時間の記録（推奨）
echo "$(date): Started stage XX" >> learning_log.txt
```

### 推奨学習時間
- **初級ステージ**: 各15-30分
- **中級ステージ**: 各30-60分  
- **上級ステージ**: 各60-90分
- **総学習時間**: 約20-30時間

---

## 🎉 学習を始めましょう！

```bash
# 今すぐ開始
./scripts/setup_linux_labs.sh $(whoami)_$(date +%Y%m%d)
cd labs
echo "Linux Command Learning Labs へようこそ！" 
echo "基本的なコマンドをマスターして、Linuxエキスパートになりましょう 🚀"
```

**Happy Learning! 📚🐧**