#!/usr/bin/env bash
#
# Stage 09 Generator: Basic input/output redirection
# Learning objective: Redirect command input/output to files using >, <, >>
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="09"
STAGE_NAME="redirects_basic"
STAGE_DESCRIPTION="Redirect command input/output using >, <, >> operators"
COMMAND_FOCUS="リダイレクト (>, <, >>) を使った入出力制御"
DIFFICULTY_LEVEL="中級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for basic redirects"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Create data file with mixed content
    cat > "$stage_dir/input_data.txt" << EOF
banana
apple
cherry
date
elderberry
FLAG{REDIRECT_SUCCESS:${SESSION_ID}}
grape
kiwi
lemon
mango
EOF

    # Create log entries that will be used for redirection exercises
    cat > "$stage_dir/system_info.txt" << EOF
System Information Report
========================
Hostname: lab-server
OS: Linux
Kernel: 5.4.0
Memory: 8GB RAM
Disk: 256GB SSD
Network: Ethernet
Status: Online
EOF

    # Create a sample config that needs to be processed
    cat > "$stage_dir/config_template.txt" << EOF
# Configuration Template
server_name=HOSTNAME
port_number=8080
database_url=localhost:5432
debug_mode=enabled
log_level=info
max_connections=100
EOF

    log "Created files for redirection exercises"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ09では、**リダイレクト**を学習します。リダイレクトは、コマンドの出力をファイルに保存したり、ファイルの内容をコマンドの入力として使用する重要な機能です。複数のファイルを処理して、最終的にフラグを見つけましょう。"

    local clear_conditions="リダイレクトを使ってファイルを処理し、フラグを見つけてください。

見つけたフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo \"ハッシュ値\" > session/09.txt
\`\`\`"

    local hints="**基本的なリダイレクト:**
- \`command > file\` - 出力をファイルに書き込み（上書き）
- \`command >> file\` - 出力をファイルに追記
- \`command < file\` - ファイルからの入力
- \`command 2> file\` - エラー出力をファイルに書き込み
- \`command > file 2>&1\` - 標準出力とエラー出力を同じファイルに

**ファイル処理の練習:**
\`\`\`bash
# ファイルの内容を確認
ls -la                          # ファイル一覧
cat input_data.txt              # データファイルを確認
head -5 system_info.txt         # システム情報を確認

# リダイレクトの基本操作
sort input_data.txt > sorted_data.txt     # ソート結果をファイルに保存
cat system_info.txt >> sorted_data.txt    # ファイルに追記
grep \"FLAG\" input_data.txt > found.txt  # 検索結果をファイルに保存
\`\`\`

**フラグの検索:**
1. 各ファイルの内容を確認
2. フラグパターン（FLAG{...}）を検索
3. リダイレクトを使って結果を整理
4. フラグをハッシュ化

**リダイレクト活用例:**
\`\`\`bash
# 複数のファイルを処理
cat input_data.txt | grep \"SUCCESS\" > results.txt
wc -l *.txt > line_counts.txt
echo \"Processing complete\" >> results.txt
\`\`\`

**ハッシュ化:**
\`\`\`bash
echo -n \"見つけたフラグ\" | md5
\`\`\`

**ヒント:**
- リダイレクトは出力の保存や整理に非常に便利
- \`>\`は上書き、\`>>\`は追記の違いに注意
- フラグは\`input_data.txt\`の中に隠されています"

    create_readme "$stage_dir" "$situation" "$clear_conditions" "$hints"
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
    
    echo "Stage 09 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi