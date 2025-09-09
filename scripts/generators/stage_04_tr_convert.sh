#!/usr/bin/env bash
#
# Stage 04 Generator: Basic text conversion with tr command
# Learning objective: Transform text using tr command for case conversion and character replacement
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="04"
STAGE_NAME="tr_convert"
STAGE_DESCRIPTION="Transform text using tr command for case and character conversion"
COMMAND_FOCUS="tr (テキスト変換・置換)"
DIFFICULTY_LEVEL="中級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for text conversion with tr"
    
    # Create lowercase flag that will be converted to proper format
    # Note: SESSION_ID may contain letters that will also be converted
    local lowercase_flag="flag{text_convert_ok:${SESSION_ID}}"
    
    # Calculate what the correct flag should be after tr conversion
    # This accounts for SESSION_ID letters being converted too
    local converted_flag
    converted_flag=$(echo "$lowercase_flag" | tr 'a-z' 'A-Z')
    
    log "Lowercase flag: $lowercase_flag"
    log "Expected converted flag: $converted_flag"
    
    # Create text file with mixed case content containing flag in lowercase
    cat > "$stage_dir/mixed_text.txt" << EOF
Welcome To The Linux Command Learning Lab!
THIS FILE CONTAINS SOME TEXT IN DIFFERENT CASES.
$lowercase_flag
Some text is lowercase, some is UPPERCASE.
You need to use the tr command to convert text properly.
PRACTICE WITH DIFFERENT TRANSFORMATIONS:
- Convert uppercase to lowercase
- Convert lowercase to uppercase
- Replace characters
The flag above should be converted to proper format.
Remember: tr is useful for character transformations.
EOF

    log "Created mixed case text file with embedded flag"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ04では、テキスト変換の**tr**コマンドを学習します。このディレクトリにある\`mixed_text.txt\`ファイルには大文字・小文字が混在したテキストがあり、その中にフラグが含まれていますが、適切な形式に変換する必要があります。"

    local clear_conditions="\`mixed_text.txt\` 内のフラグを見つけ、適切な形式に変換してください。

見つけたフラグを適切に変換し、そのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo -n \"変換したフラグ\" > session/04.txt
\`\`\`

注意: ステージ04以降は暗号化ステージのため、フラグのMD5ハッシュを提出する必要があります。"

    local hints="**基本的なtrコマンド:**
- \`tr 'a-z' 'A-Z'\` - 小文字を大文字に変換
- \`tr 'A-Z' 'a-z'\` - 大文字を小文字に変換
- \`tr '0123456789' 'abcdefghij'\` - 数字を文字に置換
- \`tr ' ' '_'\` - スペースをアンダースコアに置換
- \`cat file | tr 'a-z' 'A-Z'\` - ファイル内容をパイプで変換

**フラグの発見と変換:**
1. \`mixed_text.txt\`の内容を確認
2. フラグらしきテキストを探す（flag{...}形式）
3. 適切な大文字小文字に変換（FLAG{...}形式）
4. 変換したフラグをMD5ハッシュ化

**検索と変換例:**
\`\`\`bash
cat mixed_text.txt                    # ファイル内容を確認
cat mixed_text.txt | tr 'a-z' 'A-Z'  # 全て大文字に変換
grep \"^flag\" mixed_text.txt          # 行頭のflagを検索
grep \"^flag\" mixed_text.txt | tr 'a-z' 'A-Z'  # フラグを変換
\`\`\`

**ハッシュ化例:**
\`\`\`bash
# 変換されたフラグをハッシュ化（SESSION_IDも変換されることに注意）
echo -n \"変換後のフラグ\" | md5
\`\`\`

**重要:** SESSION_IDに英字が含まれる場合、それらも大文字に変換されます。最終的な変換結果をハッシュ化してください。"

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
    
    echo "Stage 04 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi