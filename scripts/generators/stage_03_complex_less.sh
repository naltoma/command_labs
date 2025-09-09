#!/usr/bin/env bash
#
# Stage 03 Generator: Large file navigation + first hash encryption
# Learning objective: Navigate large files effectively, introduces encryption
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="03"
STAGE_NAME="complex_less"
STAGE_DESCRIPTION="Navigate large files and discover encrypted flags"  
COMMAND_FOCUS="less, head, tail, grep (大ファイルナビゲーション)"
DIFFICULTY_LEVEL="中級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for large file navigation with encryption"
    
    local flag_plain flag_hash
    flag_plain=$(generate_stage_flag "$STAGE_ID" "$SESSION_ID" "false")
    flag_hash=$(generate_current_stage_flag)
    
    # Create large file with flag hidden in the middle
    local flag_line=42
    create_large_file "$stage_dir" "large_content.txt" "$flag_plain" "$flag_line"
    
    # Add even more content to make it realistic
    {
        echo ""
        echo "=== システムログ ==="
        for i in {1..30}; do
            echo "$(date): システムプロセス $i が正常に実行中"
        done
        echo ""
        echo "=== 設定データ ==="
        for i in {1..25}; do
            echo "config_option_$i=value_$i"
        done
        echo ""
        echo "=== ファイル終了 ==="
    } >> "$stage_dir/large_content.txt"
    
    # No decrypt script - students must find flag and hash it themselves

    log "Created large file with encrypted flag at line $flag_line"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ03へようこそ！これは**暗号化フラグ**との初めての遭遇です。このステージ以降、フラグは単純なgrep検索を防ぐためハッシュ暗号化で保護されています。適切なコマンド実行によってフラグを発見し、そのMD5ハッシュを提出する必要があります。"

    local clear_conditions="\`large_content.txt\` 内のフラグを見つけてください。フラグはファイルのどこかに隠されていますが、プレーンテキストそのものではなく、プレーンテキストの**MD5ハッシュ**を提出する必要があります。

ハッシュは32文字の16進数文字列です。セッションに保存してください:
\`\`\`bash
echo \"見つけたハッシュ\" > ../session/03.txt
\`\`\`"

    local hints="**大ファイルナビゲーション:**
- \`less filename\` - ナビゲーション機能付きインタラクティブビューアー
  - 矢印キーまたはPage Up/Downでスクロール
  - '/'キーを押してファイル内を検索
  - 'g'キーで先頭へ、'G'キーで末尾へ移動
  - 'q'キーで終了
- \`head -n 50 filename\` - 最初の50行を表示
- \`tail -n 50 filename\` - 最後の50行を表示
- \`grep pattern filename\` - テキストパターンを検索

**フラグの発見:**
1. ファイル \`large_content.txt\` には多くの行が含まれています
2. 中程にあるフラグパターンを探してください
3. lessナビゲーションまたはgrepを使用して効率的に見つける
4. 見つけたら、そのハッシュを取得する必要があります

**ハッシュ変換:**
フラグを見つけたら、MD5ハッシュに変換してください:
\`\`\`bash
echo -n \"見つけたフラグ\" | md5
\`\`\`
注意: \`echo -n\`を使用して改行文字を除いてください。

**ナビゲーション例:**
\`\`\`bash
less large_content.txt    # インタラクティブ表示
# '/'キーを押して'FLAG'と入力して検索
# または:
grep FLAG large_content.txt
head -50 large_content.txt
\`\`\`

**セキュリティ注意:** このステージ以降、直接のgrep検索は不正行為対策で機能しません。適切な発見プロセスに従う必要があります！"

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
    
    echo "Stage 03 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi