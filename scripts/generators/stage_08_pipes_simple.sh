#!/usr/bin/env bash
#
# Stage 08 Generator: Simple pipe operations  
# Learning objective: Chain commands using pipes for text processing
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="08"
STAGE_NAME="pipes_simple"
STAGE_DESCRIPTION="Chain commands using pipes for text processing"
COMMAND_FOCUS="パイプ (|) を使ったコマンド連携"
DIFFICULTY_LEVEL="中級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for simple pipe operations"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Create data file with numbers and text
    cat > "$stage_dir/data.txt" << EOF
apple 25
banana 15
cherry 30
date 10
elderberry 45
fig 20
grape 35
kiwi 12
lemon 28
mango 18
orange 22
peach 33
quince 8
raspberry 40
strawberry 16
watermelon 50
EOF

    # Create log file with mixed entries  
    cat > "$stage_dir/activity.log" << EOF
2025-01-01 09:00:01 INFO System startup completed
2025-01-01 09:05:12 DEBUG User authentication started  
2025-01-01 09:05:15 INFO Login successful for admin user
2025-01-01 09:10:23 WARN Memory usage approaching 75%
2025-01-01 09:15:34 ERROR Database connection timeout
2025-01-01 09:15:40 INFO Retrying database connection
2025-01-01 09:15:45 INFO Database connection restored
FLAG{PIPE_MASTERY:${SESSION_ID}}
2025-01-01 09:20:56 DEBUG Processing batch job #1001
2025-01-01 09:25:12 INFO Batch job completed successfully
2025-01-01 09:30:18 WARN Disk space usage at 82%
2025-01-01 09:35:29 INFO Scheduled backup started
2025-01-01 09:45:34 INFO Backup completed successfully
2025-01-01 09:50:41 DEBUG Session cleanup completed
EOF

    # Create numbers file for pipe processing
    cat > "$stage_dir/numbers.txt" << EOF
100
250
75
300
150
50
200
125
275
175
EOF

    log "Created data files for pipe processing exercises"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ08では、**パイプ（|）**を使ったコマンドの連携を学習します。パイプは、一つのコマンドの出力を別のコマンドの入力として渡すことができる強力な機能です。このディレクトリのファイルを使って、複数のコマンドを組み合わせてフラグを見つけましょう。"

    local clear_conditions="パイプを使ってコマンドを組み合わせ、フラグを効率的に見つけてください。

見つけたフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo \"ハッシュ値\" > session/08.txt
\`\`\`"

    local hints="**基本的なパイプ操作:**
- \`command1 | command2\` - command1の出力をcommand2に渡す
- \`cat file | grep pattern\` - ファイル内容から特定パターンを検索
- \`ls | wc -l\` - ファイル数をカウント
- \`cat file | head -n 5\` - 最初の5行を表示
- \`cat file | tail -n 3\` - 最後の3行を表示
- \`cat file | sort\` - 内容をソート
- \`cat file | grep pattern | wc -l\` - パターン数をカウント

**複数パイプの組み合わせ例:**
\`\`\`bash
# ファイル内容を確認
cat data.txt
cat activity.log  
cat numbers.txt

# パイプを使った検索
cat activity.log | grep \"FLAG\"
cat activity.log | grep \"INFO\" | head -3
cat data.txt | sort | tail -5

# フラグを見つけて処理
cat activity.log | grep \"FLAG{\" | head -1
\`\`\`

**データ処理の練習:**
\`\`\`bash
# 数値データの処理
cat numbers.txt | sort -n        # 数値順ソート
cat data.txt | sort -k2 -n       # 2列目で数値ソート
cat activity.log | grep \"INFO\" | wc -l  # INFO行数カウント
\`\`\`

**フラグ検索とハッシュ化:**
\`\`\`bash
# フラグを探す
cat activity.log | grep \"FLAG\"
# 特定パターンの抽出
cat activity.log | grep \"MASTERY\" | head -1
# ハッシュ化
echo -n \"見つけたフラグ\" | md5
\`\`\`

**ヒント:**
- パイプは左から右へ順番に処理されます
- 複数のパイプを組み合わせて複雑な処理も可能
- \`grep\`、\`sort\`、\`head\`、\`tail\`、\`wc\`などがパイプでよく使われます"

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
    
    echo "Stage 08 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi