#!/usr/bin/env bash
#
# Stage 05 Generator: ROT13 decryption using tr command
# Learning objective: Decrypt ROT13 encoded text using character translation
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="05"
STAGE_NAME="tr_rot13"
STAGE_DESCRIPTION="Decrypt ROT13 encoded text using tr command"
COMMAND_FOCUS="tr (ROT13復号化)"
DIFFICULTY_LEVEL="中級"

# ROT13 encoding function for generating encrypted content
rot13_encode() {
    echo "$1" | tr 'A-Za-z' 'N-ZA-Mn-za-m'
}

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for ROT13 decryption"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Generate ROT13 encoded flag
    local original_flag="FLAG{ROT13_DECODED:${SESSION_ID}}"
    local encoded_flag
    encoded_flag=$(rot13_encode "$original_flag")
    
    # Create file with ROT13 encoded content
    cat > "$stage_dir/encrypted_message.txt" << EOF
Guvf svyr pbagnvaf ROT13 rapelcgrq grkg.
$(rot13_encode "You need to decode this message to find the flag.")

$(rot13_encode "The flag is hidden in this text:")
$encoded_flag

$(rot13_encode "Use the tr command to decrypt ROT13 encoding.")
$(rot13_encode "ROT13 shifts each letter by 13 positions in the alphabet.")
$(rot13_encode "For example: A becomes N, B becomes O, etc.")

$(rot13_encode "Hint: tr 'A-Za-z' 'N-ZA-Mn-za-m' will decode ROT13.")
$(rot13_encode "Good luck with your decryption!")
EOF

    log "Created ROT13 encoded message file"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ05では、**ROT13暗号**の復号化を学習します。ROT13は各文字をアルファベット上で13文字シフトする古典的な暗号方式です。\`encrypted_message.txt\`ファイルには ROT13 で暗号化されたメッセージとフラグが含まれています。"

    local clear_conditions="ROT13で暗号化されたファイルを復号化し、フラグを見つけてください。

復号化したフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo -n \"復号化したフラグ\" | md5 > session/05.txt
\`\`\`"

    local clear_conditions="ROT13で暗号化されたファイルを復号化し、フラグを見つけてください。

復号化したフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo \"ハッシュ値\" > session/05.txt
\`\`\`"

    local hints="**ROT13復号化について:**
- ROT13は各文字を13文字後ろにシフトする暗号
- A→N, B→O, C→P ... N→A, O→B, P→C
- 同じ変換を2回行うと元に戻る（ROT13の特性）
- 詳細: https://ja.wikipedia.org/wiki/ROT13

**練習: ROT1復号化の例（1文字シフト）:**
\`\`\`bash
# ROT1復号化のパターン（学習用）
echo \"Ifmmp\" | tr 'A-Za-z' 'ZA-Yz-za-y'  # \"Hello\"になる

# ROT1の変換テーブル:
# A→Z, B→A, C→B ... Z→Y
# a→z, b→a, c→b ... z→y
\`\`\`

**手順:**
1. 暗号化されたファイルの内容を確認
2. ROT13の変換パターンを理解する
3. tr コマンドで適切な復号化を実行
4. 復号化されたテキストからフラグを見つける
5. フラグのMD5ハッシュを計算

**変換パターンの考え方:**
\`\`\`bash
cat encrypted_message.txt                    # 暗号文を確認
# ROT13復号化には適切な文字マッピングが必要
# アルファベットを13文字シフトして考える
\`\`\`

**ハッシュ化例:**
\`\`\`bash
echo -n \"復号化したフラグ\" | md5
\`\`\`

**ヒント:** 
- ROT13は対称暗号なので、エンコードとデコードに同じ変換を使用
- A-Zを13文字シフトしたマッピングを tr コマンドで作成
- 小文字a-zも同様に13文字シフト"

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
    
    echo "Stage 05 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi