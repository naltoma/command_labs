#!/usr/bin/env bash
#
# Stage 15 Generator: Text processing with awk command
# Learning objective: Learn pattern scanning and data extraction using awk
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="15"
STAGE_NAME="awk_basics"
STAGE_DESCRIPTION="Learn pattern scanning and data extraction using awk"
COMMAND_FOCUS="awk, パターンマッチング (データ処理)"
DIFFICULTY_LEVEL="上級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for text processing"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Create a simple access log for basic awk practice
    cat > "$stage_dir/simple_log.txt" << EOF
192.168.1.100 GET /index.html 200 1234
192.168.1.101 POST /login 401 512
192.168.1.102 GET /admin 403 256
192.168.1.103 GET /api/users 200 2048
192.168.1.104 POST /api/data 200 4096
192.168.1.105 GET /secret 200 FLAG{TEXT_PROCESSED_SUCCESSFUL:${SESSION_ID}}
192.168.1.106 GET /profile 200 1536
192.168.1.107 PUT /settings 200 256
192.168.1.108 DELETE /cache 204 0
192.168.1.109 GET /health 200 32
EOF

    # Create a CSV data file for column practice
    cat > "$stage_dir/sales_data.csv" << EOF
Date,Product,Price,Quantity,Total,Salesperson
2024-01-01,Laptop,1200,2,2400,Alice
2024-01-02,Mouse,25,10,250,Bob
2024-01-03,Keyboard,75,5,375,Charlie
2024-01-04,Monitor,300,3,900,Diana
2024-01-05,Headset,150,4,600,Eve
EOF

    log "Created data files for awk processing"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    # Write the simplified README manually to avoid heredoc issues
    cat > "$stage_dir/README.md" << 'EOF'
# ステージ 15: awk_basics

**学習コマンド**: awk, パターンマッチング (データ処理)  
**難易度**: 上級

## 状況

ステージ15では、**基本的なテキスト処理**について学習します。`awk`コマンドを使って、ログファイルやCSVデータから必要な列を抽出する基本操作を学びましょう。awkは列指向のデータ処理でよく使われる便利なツールです。

## クリア条件

awkコマンドを使って、ログファイルから隠されたフラグを抽出してください。

見つけたフラグのMD5ハッシュをセッションに保存してください:
```bash
echo "ハッシュ値" > session/15.txt
```

## ヒント

**基本的なawkコマンド:**
- `awk '{print $1}' file` - 1列目を出力
- `awk '{print $2}' file` - 2列目を出力
- `awk '{print $NF}' file` - 最後の列を出力
- `awk '/pattern/ {print}' file` - パターンに一致する行を出力

**ファイルの確認:**
```bash
cat simple_log.txt                  # シンプルなログファイル
cat sales_data.csv                  # CSVデータファイル
```

**基本的な列抽出:**
```bash
# 全ての行の1列目（IPアドレス）を表示
awk '{print $1}' simple_log.txt

# 全ての行の2列目（HTTPメソッド）を表示  
awk '{print $2}' simple_log.txt

# 全ての行の3列目（パス）を表示
awk '{print $3}' simple_log.txt

# 全ての行の最後の列を表示
awk '{print $NF}' simple_log.txt
```

**パターンマッチング:**
```bash
# "secret"を含む行を表示
awk '/secret/ {print}' simple_log.txt

# GETリクエストの行のみ表示
awk '/GET/ {print}' simple_log.txt

# ステータスコード200の行のみ表示
awk '/200/ {print}' simple_log.txt
```

**CSVデータの処理:**
```bash
# カンマ区切りで2列目（商品名）を抽出
awk -F',' '{print $2}' sales_data.csv

# ヘッダーを除いてデータを表示
awk -F',' 'NR>1 {print $2}' sales_data.csv
```

**ハッシュ化:**
```bash
echo -n "見つけたフラグ" | md5
```

**ヒント:**
- フラグは`simple_log.txt`のどこかに隠されています
- `/secret`パスにアクセスしている行を探してみましょう
- その行の最後の列（6列目）にフラグが含まれています
- `awk '/secret/ {print $NF}' simple_log.txt`で最後の列を抽出できます

---

*注意: 発見したフラグを `../session/15.txt` に保存し、別ターミナルでlabsディレクトリ内から `./grade.sh 15` で検証してください*
EOF
    
    return 0
}

main() {
    if [[ $# -lt 2 ]]; then
        echo "Usage: $0 <SESSION_ID> <TARGET_DIR>"
        exit 1
    fi
    
    SESSION_ID="$1"
    TARGET_DIR="$2"
    
    if ! run_stage_generator; then
        exit 1
    fi
    
    echo "Stage 15 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi