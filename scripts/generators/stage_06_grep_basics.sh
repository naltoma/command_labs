#!/usr/bin/env bash
#
# Stage 06 Generator: Basic grep for file searching
# Learning objective: Search for text patterns within files using grep
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="06"
STAGE_NAME="grep_basics"
STAGE_DESCRIPTION="Search for text patterns within files using grep"
COMMAND_FOCUS="grep (ファイル内検索)"
DIFFICULTY_LEVEL="中級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for basic grep searching"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Create multiple files with different content
    cat > "$stage_dir/log_file_1.txt" << EOF
2025-01-01 10:00:01 INFO Application started
2025-01-01 10:00:02 DEBUG Initialization complete
2025-01-01 10:00:05 ERROR Database connection failed
2025-01-01 10:00:10 INFO Retrying database connection
2025-01-01 10:00:15 INFO Database connected successfully
2025-01-01 10:00:20 WARN Memory usage at 80%
EOF

    cat > "$stage_dir/log_file_2.txt" << EOF
2025-01-01 11:00:01 INFO User login: admin
2025-01-01 11:00:05 INFO Processing request #12345
2025-01-01 11:00:10 ERROR Authentication failed for user: guest
2025-01-01 11:00:15 INFO System backup started
FLAG{SEARCH_SUCCESS:${SESSION_ID}}
2025-01-01 11:00:25 INFO System backup completed
EOF

    cat > "$stage_dir/log_file_3.txt" << EOF
2025-01-01 12:00:01 DEBUG Session created: sess_xyz123
2025-01-01 12:00:02 INFO Request processed successfully
2025-01-01 12:00:05 WARN Disk space low
2025-01-01 12:00:10 ERROR File not found: /tmp/missing.txt
2025-01-01 12:00:15 INFO Cleanup completed
EOF

    cat > "$stage_dir/config.txt" << EOF
# Application Configuration
server_port=8080
database_host=localhost
database_port=5432
debug_mode=false
log_level=INFO
max_connections=100
EOF

    cat > "$stage_dir/notes.txt" << EOF
These are some random notes about the system.
Remember to check the log files regularly.
The flag might be hidden somewhere in the logs.
Use grep to search efficiently through multiple files.
Sometimes you need to search case-insensitively.
EOF

    log "Created multiple files with grep search targets"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ06では、**grep**コマンドによるファイル内検索を学習します。このディレクトリには複数のログファイルとテキストファイルがあります。これらのファイルの中からフラグを効率的に検索する必要があります。"

    local clear_conditions="複数のファイルの中からフラグを見つけてください。

見つけたフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo \"ハッシュ値\" > session/06.txt
\`\`\`"

    local hints="**基本的なgrepコマンド:**
- \`grep \"pattern\" file\` - ファイル内でパターンを検索
- \`grep \"pattern\" file1 file2\` - 複数ファイルを検索
- \`grep \"pattern\" *.txt\` - ワイルドカードでファイル指定
- \`grep -i \"pattern\" file\` - 大文字小文字を区別しない検索
- \`grep -n \"pattern\" file\` - 行番号付きで表示
- \`grep -r \"pattern\" .\` - 再帰的にディレクトリを検索

**フラグの検索:**
1. まずファイル一覧を確認: \`ls\`
2. 各ファイルの内容を簡単に確認
3. フラグパターン（FLAG{...}）を検索
4. 見つけたフラグをハッシュ化

**検索例:**
\`\`\`bash
ls                           # ファイル確認
grep \"FLAG\" *.txt          # 全txtファイルでFLAGを検索
grep -i \"flag\" *.txt       # 大文字小文字区別なし検索
grep -n \"FLAG\" *           # 行番号付きで検索
head -5 log_file_*.txt       # ログファイルの先頭を確認
\`\`\`

**ハッシュ化の例:**
\`\`\`bash
echo -n \"見つけたフラグ\" | md5
\`\`\`

**ヒント:** 
- 複数のファイルがあるので、効率的に検索するためにワイルドカードを活用しましょう
- grepは大文字小文字を区別するので、必要に応じて-iオプションを使いましょう"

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
    
    echo "Stage 06 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi