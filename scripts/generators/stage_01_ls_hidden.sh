#!/usr/bin/env bash
#
# Stage 01 Generator: Basic ls -a hidden file discovery
# Learning objective: Understand hidden files and ls command options
#

set -euo pipefail

# Get script directory and source base
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="01"
STAGE_NAME="ls_hidden"
STAGE_DESCRIPTION="Discover hidden files using ls -a command"
COMMAND_FOCUS="ls, ls -a (隠しファイルを含むファイル一覧表示)"
DIFFICULTY_LEVEL="初級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for basic ls -a discovery"
    
    # Generate flag for this stage
    local flag
    flag=$(generate_current_stage_flag)
    
    # Create hidden file containing the flag
    create_hidden_file "$stage_dir" "hidden_flag" "$flag"
    
    # Create some regular files to make it more realistic
    echo "これは通常のファイルです。単純な 'ls' コマンドで確認できます。" > "$stage_dir/readme.txt"
    echo "練習用の表示可能ファイルです。" > "$stage_dir/notes.txt" 
    echo "Linux コマンドラボへようこそ！" > "$stage_dir/welcome.txt"
    
    # Create another hidden file (red herring)
    create_hidden_file "$stage_dir" "config" "# 隠し設定ファイル\n# これは探しているものではありません"
    
    log "Created hidden flag file and supporting content"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="初めてのLinuxコマンドラボに入りました！いくつかのファイルがあるディレクトリにいますが、見た目以上のものがあるかもしれません。Linuxの隠しファイルはドット（.）で始まり、デフォルトの \`ls\` コマンドでは表示されません。"

    local clear_conditions="このディレクトリ内の隠しフラグを見つけてください。

見つけたら、セッションファイルに保存してください:
\`\`\`bash
echo \"FLAG{見つけたフラグ}\" > ../session/01.txt
\`\`\`
なお、フラグ形式は\`FLAG{文字列:${SESSION_ID}}\`です。"

    local hints="**基本コマンド:**
- \`ls\` - 現在のディレクトリの表示可能ファイルを一覧表示
- \`ls -a\` - 隠しファイル（.で始まるもの）を含む全てのファイルを表示
- \`cat filename\` - ファイルの内容を表示

**手順:**
1. まず \`ls\` で表示可能なファイルを確認
2. 次に \`ls -a\` で隠しファイルを含む全ファイルを表示
3. ドット（.）で始まるファイルを探す
4. \`cat\` を使って隠しファイルの内容を確認
5. フラグが含まれているファイルを見つける！

**例:**
\`\`\`bash
ls                    # 表示可能ファイルを表示
ls -a                 # 全ファイル（隠しファイル含む）を表示
cat .hidden_filename  # 隠しファイルを読む
\`\`\`

**ヒント:** 隠しファイルは通常、設定やシステムファイルに使用されます。\`-a\` フラグは \"all\"（すべて）を意味します。"

    create_readme "$stage_dir" "$situation" "$clear_conditions" "$hints"
    return 0
}

# Main execution
main() {
    if [[ $# -lt 2 ]]; then
        echo "Usage: $0 <SESSION_ID> <TARGET_DIR>"
        exit 1
    fi
    
    SESSION_ID="$1"
    TARGET_DIR="$2"
    
    log "Initializing Stage 01 generator"
    log "Session ID: $SESSION_ID"
    log "Target directory: $TARGET_DIR"
    
    if ! run_stage_generator; then
        error "Failed to generate stage"
        exit 1
    fi
    
    echo "Stage 01 generated successfully"
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi