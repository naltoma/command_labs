#!/usr/bin/env bash
#
# Stage 14 Generator: Text editing with sed command
# Learning objective: Learn stream editing and text transformation using sed
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="14"
STAGE_NAME="sed_basics"
STAGE_DESCRIPTION="Learn stream editing and text transformation using sed"
COMMAND_FOCUS="sed, 正規表現 (テキスト編集)"
DIFFICULTY_LEVEL="上級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for text editing"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Create a log file where the flag is split and needs sed processing to reconstruct
    cat > "$stage_dir/system_log_raw.txt" << EOF
2024-01-15 08:00:01 [INFO] System startup initiated
2024-01-15 08:00:02 [INFO] Loading configuration from config.xml
2024-01-15 08:00:05 [ERROR] Database connection failed - retrying  
2024-01-15 08:00:08 [INFO] Database connected successfully
2024-01-15 08:00:10 [WARN] Memory usage high: 85%
2024-01-15 08:00:15 [INFO] User authentication module loaded
2024-01-15 08:00:20 [DEBUG] Session part1: [ENCODED]FLAG{TEXT_PROCESSED[/ENCODED] 
2024-01-15 08:00:21 [DEBUG] Session part2: [ENCODED]:${SESSION_ID}[/ENCODED]
2024-01-15 08:00:22 [DEBUG] Session part3: [ENCODED]}[/ENCODED] complete
2024-01-15 08:00:25 [INFO] Web server started on port 80
2024-01-15 08:00:30 [ERROR] SSL certificate validation failed
2024-01-15 08:00:35 [INFO] Fallback to HTTP mode enabled
2024-01-15 08:00:40 [WARN] Security warning: HTTP mode is not secure
2024-01-15 08:00:45 [INFO] Application ready to accept connections
EOF

    # Create a messy log that requires sed processing to clean up and reveal information
    cat > "$stage_dir/access_log_messy.txt" << EOF
[CLEANUP_NEEDED] 192.168.1.100 - - [15/Jan/2024:08:30:01 +0000] "GET /index.html HTTP/1.1" 200 1234
[CLEANUP_NEEDED] 192.168.1.101 - - [15/Jan/2024:08:30:15 +0000] "POST /login HTTP/1.1" 401 512  
[CLEANUP_NEEDED] 192.168.1.102 - - [15/Jan/2024:08:30:30 +0000] "GET /admin HTTP/1.1" 403 256
MALFORMED_ENTRY_DELETE_ME: This is not a proper log entry
[CLEANUP_NEEDED] 192.168.1.103 - - [15/Jan/2024:08:31:01 +0000] "GET /api/users HTTP/1.1" 200 2048
[SYSTEM_MESSAGE] Admin accessed sensitive area at 08:31:15
[CLEANUP_NEEDED] 192.168.1.104 - - [15/Jan/2024:08:31:15 +0000] "POST /api/data HTTP/1.1" 200 4096
[CLEANUP_NEEDED] 192.168.1.105 - - [15/Jan/2024:08:32:00 +0000] "GET /status HTTP/1.1" 200 128
EOF

    # Create text replacement exercise file
    cat > "$stage_dir/document_draft.txt" << EOF
Dear Customer,

Thank you for contacting OLD_COMPANY_NAME support.
We appreciate your business with OLD_COMPANY_NAME.

Our OLD_COMPANY_NAME team will assist you promptly.
Please visit our website at http://OLD_COMPANY_NAME.com

Best regards,
OLD_COMPANY_NAME Support Team

P.S. This document contains sensitive information: OLD_COMPANY_NAME_SECRET_FLAG{TEXT_PROCESSED:${SESSION_ID}}_CONFIDENTIAL
Please handle with care.
EOF

    # Create a log file with mixed content for advanced sed practice
    cat > "$stage_dir/server_log.txt" << EOF
[2024-01-15 09:00:01] INFO: Server started
[2024-01-15 09:00:02] ERROR: Database connection failed
[2024-01-15 09:00:03] WARN: Retrying connection
[2024-01-15 09:00:04] INFO: Database connected successfully
[2024-01-15 09:00:05] DEBUG: Loading user data
[2024-01-15 09:00:06] INFO: 150 users loaded
[2024-01-15 09:00:07] ERROR: Cache initialization failed
[2024-01-15 09:00:08] INFO: Fallback cache enabled
[2024-01-15 09:00:09] WARN: Memory usage high: 85%
[2024-01-15 09:00:10] INFO: System ready to accept connections
EOF

    log "Created text files requiring sed processing"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ14では、**テキスト編集とストリーム処理**について学習します。\`sed\`コマンドを使って、ログファイルから情報を抽出し、テキストの置換・加工を行って隠されたフラグを発見しましょう。sedは実際のシステム管理やログ処理で頻繁に使用される重要なツールです。"

    local clear_conditions="sedコマンドを使ってログファイルからフラグを抽出し、発見してください。

見つけたフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo \"ハッシュ値\" > session/14.txt
\`\`\`"

    local hints="**基本的なsedコマンド:**
- \`sed 's/old/new/g' file\` - 文字列置換（全ての出現箇所）
- \`sed 's/old/new/' file\` - 文字列置換（各行の最初のみ）
- \`sed -n 'Np' file\` - N行目のみ出力
- \`sed '/pattern/d' file\` - パターンに一致する行を削除
- \`sed '/pattern/p' file\` - パターンに一致する行を出力

**ファイル内容の確認:**
\`\`\`bash
cat system_log_raw.txt              # システムログを確認
cat access_log_messy.txt            # アクセスログを確認
cat document_draft.txt              # ドキュメントドラフトを確認
cat server_log.txt                  # サーバーログを確認
\`\`\`

**sedを使った情報抽出（grepでは不十分）:**
\`\`\`bash
# フラグは[ENCODED]タグで囲まれて分割されている
grep \"part1\" system_log_raw.txt                       # grepでは行全体のみ取得
grep \"part2\" system_log_raw.txt  
grep \"part3\" system_log_raw.txt

# sedなら[ENCODED]タグ内のみ抽出可能
sed -nE 's/.*part1: \\[ENCODED\\](.+)\\[\\/ENCODED\\].*/\\1/p' system_log_raw.txt
sed -nE 's/.*part2: \\[ENCODED\\](.+)\\[\\/ENCODED\\].*/\\1/p' system_log_raw.txt
sed -nE 's/.*part3: \\[ENCODED\\](.+)\\[\\/ENCODED\\].*/\\1/p' system_log_raw.txt

# 各部分を抽出して結合すると完全なフラグが得られる
\`\`\`

**ログクリーンアップ（変換前後の確認付き）:**
\`\`\`bash
# 変換前の状態を確認
echo "=== 変換前 ==="
head -3 access_log_messy.txt

# 不要プレフィックスを削除
echo "=== [CLEANUP_NEEDED]削除後 ==="
sed 's/\\[CLEANUP_NEEDED\\] //' access_log_messy.txt | head -3

# 不正な行を削除
echo "=== 不正行削除後 ==="
sed '/MALFORMED_ENTRY_DELETE_ME/d' access_log_messy.txt | wc -l
echo "元の行数と削除後の行数を比較してください"

# 複数の変換を組み合わせ
echo "=== 完全クリーンアップ後 ==="
sed -E '/MALFORMED_ENTRY_DELETE_ME/d; s/\\[CLEANUP_NEEDED\\] //; s/\\[SYSTEM_MESSAGE\\]/[INFO]/' access_log_messy.txt
\`\`\`

**ログ処理の例:**
\`\`\`bash
# エラーログのみ抽出
sed -n '/ERROR/p' server_log.txt

# 特定の時間範囲を抽出
sed -n '/09:00:0[5-9]/p' server_log.txt

# ログレベルを削除
sed 's/\\[[^]]*\\] \\([A-Z]*\\): //' server_log.txt
\`\`\`

**高度なsed技法:**
\`\`\`bash
# 行番号付きで出力
sed = filename | sed 'N;s/\\n/\\t/'

# 空行を削除
sed '/^$/d' filename

# 行の前後に文字を追加
sed 's/.*/--- & ---/' filename
\`\`\`

**ハッシュ化:**
\`\`\`bash
echo -n \"見つけたフラグ\" | md5
\`\`\`

**ヒント:**
- フラグは\`system_log_raw.txt\`で3つのpartに分割され、\`[ENCODED]\`タグで囲まれています
- grepでは行全体しか取得できませんが、sedなら\`[ENCODED]\`タグ内だけを抽出できます
- part1: \"FLAG{TEXT_PROCESSED\", part2: \":SESSION_ID\", part3: \"}\"
- 拡張正規表現\`-E\`を使用し、キャプチャグループ\`(.+)\`でパターンを抽出
- \`\\[\\/ENCODED\\]\`のようにスラッシュもエスケープが必要です
- 各partを抽出後、文字列として結合して完全なフラグを構築してください
- grepの\`|\`演算子を使う場合は\`\\|\`または\`-E\`オプションが必要です"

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
    
    echo "Stage 14 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi