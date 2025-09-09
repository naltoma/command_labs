#!/usr/bin/env bash
#
# Stage 07 Generator: Recursive grep searching
# Learning objective: Search recursively through directory structures using grep -r
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="07"
STAGE_NAME="grep_recursive"
STAGE_DESCRIPTION="Search recursively through directories using grep -r"
COMMAND_FOCUS="grep -r (再帰的検索)"
DIFFICULTY_LEVEL="中級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for recursive grep searching"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Create directory structure
    mkdir -p "$stage_dir/app/src"
    mkdir -p "$stage_dir/app/config"
    mkdir -p "$stage_dir/app/logs/2025/01"
    mkdir -p "$stage_dir/system/bin"
    mkdir -p "$stage_dir/system/lib"
    mkdir -p "$stage_dir/docs/user"
    mkdir -p "$stage_dir/docs/admin"
    
    # Create files in various directories
    cat > "$stage_dir/app/src/main.py" << EOF
#!/usr/bin/env python3
# Main application file
import sys
import os

def main():
    print("Application starting...")
    # TODO: Add authentication
    return 0

if __name__ == "__main__":
    main()
EOF

    cat > "$stage_dir/app/config/settings.conf" << EOF
# Application settings
server_host=localhost
server_port=8080
database_url=postgresql://localhost:5432/mydb
debug=false
EOF

    cat > "$stage_dir/app/logs/2025/01/access.log" << EOF
2025-01-01 10:00:01 GET /api/users 200
2025-01-01 10:00:02 POST /api/login 401
2025-01-01 10:00:05 GET /api/dashboard 200
FLAG{RECURSIVE_FOUND:${SESSION_ID}}
2025-01-01 10:00:10 GET /api/settings 403
EOF

    cat > "$stage_dir/system/bin/startup.sh" << EOF
#!/bin/bash
# System startup script
echo "Starting system services..."
/usr/local/bin/database_server &
/usr/local/bin/web_server &
echo "All services started"
EOF

    cat > "$stage_dir/system/lib/utils.txt" << EOF
Library utilities and helper functions
This file contains various system utilities
Used by multiple applications across the system
EOF

    cat > "$stage_dir/docs/user/manual.txt" << EOF
User Manual
===========

This is the user manual for the Linux command learning system.
Please read through all sections carefully.

Chapter 1: Getting Started
- How to navigate directories
- Basic file operations
EOF

    cat > "$stage_dir/docs/admin/setup.txt" << EOF
Administrator Setup Guide
========================

This guide covers system administration tasks.
Follow these steps to configure the system properly.

1. Install required packages
2. Configure database connections
3. Set up user permissions
EOF

    # Create a hidden file
    cat > "$stage_dir/.hidden_notes" << EOF
These are hidden notes.
Not easily visible with regular ls command.
Contains system configuration notes.
EOF

    log "Created complex directory structure with nested files"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ07では、**再帰的grep検索**を学習します。このディレクトリには複雑なディレクトリ構造があり、その中のどこかにフラグが隠されています。\`grep -r\`コマンドを使って効率的にディレクトリ全体を検索する必要があります。"

    local clear_conditions="ディレクトリ構造全体を再帰的に検索し、フラグを見つけてください。

見つけたフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo \"ハッシュ値\" > session/07.txt
\`\`\`"

    local hints="**再帰的grep検索:**
- \`grep -r \"pattern\" directory\` - ディレクトリを再帰的に検索
- \`grep -r \"pattern\" .\` - 現在のディレクトリ以下を全て検索
- \`grep -rn \"pattern\" .\` - 行番号付きで再帰検索
- \`grep -ri \"pattern\" .\` - 大文字小文字区別なしで再帰検索
- \`grep -r --include=\"*.txt\" \"pattern\" .\` - 特定拡張子のみ検索

**ディレクトリ構造の確認:**
- \`ls -la\` - ファイル・ディレクトリ一覧（隠しファイル含む）
- \`tree\` - ツリー構造で表示（利用可能な場合）
- \`find . -type f\` - 全ファイルを再帰的に表示

**効率的な検索手順:**
1. ディレクトリ構造を把握
2. フラグパターンを再帰的に検索
3. 見つけたフラグの場所を確認
4. フラグをハッシュ化

**検索例:**
\`\`\`bash
ls -la                          # 現在のディレクトリ確認
grep -r \"FLAG\" .              # 再帰的にFLAGを検索
grep -rn \"FOUND\" .            # 行番号付きで検索（練習）
find . -name \"*.log\"          # ログファイルを探す
grep -r \"FLAG{\" . | head -3  # 結果を制限して表示
\`\`\`

**ハッシュ化:**
\`\`\`bash
echo -n \"見つけたフラグ\" | md5
\`\`\`

**ヒント:** 
- 複雑なディレクトリ構造なので、手動で各ファイルを確認するより\`grep -r\`が効率的
- 隠しファイル（.で始まる）も検索対象に含まれることを覚えておきましょう"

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
    
    echo "Stage 07 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi