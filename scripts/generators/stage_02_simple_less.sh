#!/usr/bin/env bash
#
# Stage 02 Generator: Simple text file viewing with less/head
# Learning objective: Basic text file navigation and viewing
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="02"
STAGE_NAME="simple_less" 
STAGE_DESCRIPTION="View text content with less and head commands"
COMMAND_FOCUS="less, head, cat (テキストファイル表示)"
DIFFICULTY_LEVEL="初級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for simple text viewing"
    
    local flag
    flag=$(generate_current_stage_flag)
    
    # Create simple text file with flag at the beginning
    cat > "$stage_dir/content.txt" << EOF
$flag

ステージ02へようこそ！フラグの発見に成功しました。

このファイルは基本的なテキスト表示コマンドを説明します:
- cat: ファイル全体の内容を表示
- less: 大きなファイル用のインタラクティブページャー（'q'キーで終了）
- head: ファイルの最初の数行を表示
- tail: ファイルの最後の数行を表示

Linuxコマンドを段階的に学習することで自信を築きましょう！

このファイルを表示するために異なるコマンドを練習してください:
- 'cat content.txt' ですべてを一度に表示
- 'less content.txt' でインタラクティブ表示（'q'キーで終了）
- 'head content.txt' で最初の数行のみ表示

フラグはこのファイルの最初にありました。
セッションファイルに保存することを忘れないでください！
EOF

    log "Created content file with flag at beginning"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ01お疲れ様でした！今度はテキストファイルの内容を表示する必要があります。このディレクトリには \`content.txt\` というファイルがあり、その中にフラグが含まれています。"

    local clear_conditions="\`content.txt\` の最初にあるフラグを見つけてください。

フラグをセッションに保存してください:
\`\`\`bash
echo \"FLAG{見つけたフラグ}\" > ../session/02.txt
\`\`\`
なお、フラグ形式は\`FLAG{文字列:${SESSION_ID}}\`です。"

    local hints="**テキスト表示コマンド:**
- \`cat filename\` - ファイル全体の内容を一度に表示
- \`less filename\` - インタラクティブビューアー（'q'キーで終了、矢印キーでスクロール）
- \`head filename\` - ファイルの最初の10行を表示
- \`head -n 5 filename\` - ファイルの最初の5行を表示

**手順:**
1. \`ls\` でファイル一覧を表示し、利用可能なファイルを確認
2. テキスト表示コマンドを使用して \`content.txt\` を読む
3. フラグはファイルの最初にあります
4. 正確なフラグテキストをセッションファイルにコピー

**例:**
\`\`\`bash
ls                    # 利用可能なファイルを確認
cat content.txt       # ファイル全体の内容を表示
# または
head content.txt      # 最初の数行を表示
# または
less content.txt      # インタラクティブ表示（'q'キーで終了）
\`\`\`

**ヒント:** \`less\` コマンドは大きなファイルに非常に便利です。矢印キーやPage Up/Downでナビゲーション、'q'キーで終了できます。"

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
    
    echo "Stage 02 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi