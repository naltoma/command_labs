#!/usr/bin/env bash
#
# Stage 12 Generator: Basic data sorting with sort command
# Learning objective: Sort and organize data using various sort options
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="12"
STAGE_NAME="sort_basics"
STAGE_DESCRIPTION="Sort and organize data using various sort options"
COMMAND_FOCUS="sort, uniq (データソート・整理)"
DIFFICULTY_LEVEL="中級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for data sorting"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Create unsorted data file where the flag is split across multiple entries
    # that only make sense when sorted properly
    cat > "$stage_dir/student_scores.txt" << EOF
Alice,85,Mathematics
Bob,92,Physics  
Charlie,78,Chemistry
Diana,96,Biology
Eve,83,Mathematics
Frank,88,Physics
Grace,91,Chemistry
Henry,75,Biology
Ivy,94,Mathematics
Jack,87,Physics
Kate,89,Chemistry
Leo,82,Biology
Mary,90,Mathematics
Nick,86,Physics
FLAG_PIECE_3,100,ZZZ_Final
FLAG_PIECE_1,98,AAA_Start
FLAG_PIECE_2,99,MMM_Middle
EOF

    # Create a cipher file where each line has a number and letter  
    # When sorted numerically, the letters spell out: FLAG{DATA_SORTED:SESSION_ID}
    
    # Create cipher data with SESSION_ID processing
    # Build the complete file content in one go to avoid any ordering issues
    
    # Convert SESSION_ID to array of characters
    local session_chars=()
    local i=0
    while [ $i -lt ${#SESSION_ID} ]; do
        session_chars+=("${SESSION_ID:$i:1}")
        i=$((i + 1))
    done
    
    # Calculate closing brace position
    local brace_pos=$((18 + ${#SESSION_ID}))
    
    # Create complete file with fixed structure + dynamic SESSION_ID
    {
        echo "15,E"
        echo "03,A" 
        echo "12,O"
        echo "07,A"
        echo "16,D"
        echo "11,S"
        echo "01,F"
        echo "05,{"
        echo "13,R"
        echo "02,L"
        echo "06,D"
        echo "14,T"
        echo "09,A"
        echo "17,:"
        echo "04,G"
        echo "10,_"
        echo "08,T"
        
        # Add SESSION_ID characters at positions 18+
        local pos=18
        for char in "${session_chars[@]}"; do
            echo "${pos},${char}"
            pos=$((pos + 1))
        done
        
        # Add closing brace
        echo "${brace_pos},}"
        
    } > "$stage_dir/cipher_data.txt"

    # Create file with mixed data types for sorting practice
    cat > "$stage_dir/inventory_data.txt" << EOF
item001,laptop,1200,electronics
item010,mouse,25,electronics  
item002,keyboard,75,electronics
item020,chair,150,furniture
item003,monitor,300,electronics
item030,desk,200,furniture
item004,printer,180,electronics
item040,lamp,45,furniture
item005,tablet,400,electronics
item050,bookshelf,120,furniture
EOF

    # Create file with dates and events
    cat > "$stage_dir/events_log.txt" << EOF
2025-03-15,System Backup,Completed
2025-01-10,Database Update,Failed
2025-02-28,Security Audit,Completed
2025-01-05,Server Maintenance,Completed  
2025-04-01,Software Update,Pending
2025-02-14,Network Check,Completed
2025-03-30,Data Migration,In Progress
2025-01-20,Backup Verification,Completed
EOF

    # Create numbers file for numeric sorting practice
    cat > "$stage_dir/numbers.txt" << EOF
100
25
300
5
150
75
200
50
250
10
EOF

    log "Created various data files for sorting exercises"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ12では、**データソート**について学習します。\`sort\`コマンドを使って、様々な形式のデータを効率的に整理・ソートし、隠されたフラグを見つけましょう。異なるソート条件を試して、データ処理のスキルを身につけます。"

    local clear_conditions="データをソートして、フラグを見つけてください。

見つけたフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo \"ハッシュ値\" > session/12.txt
\`\`\`"

    local hints="**基本的なsortコマンド:**
- \`sort file\` - アルファベット順（辞書順）でソート
- \`sort -n file\` - 数値順でソート  
- \`sort -r file\` - 辞書順逆順ソート
- \`sort -nr file\` - 数値逆順ソート
- \`sort -k2 file\` - 2列目でソート
- \`sort -t',' -k2 file\` - カンマ区切りで2列目ソート（辞書順）
- \`sort -t',' -k2n file\` - カンマ区切りで2列目を数値ソート
- \`sort -u file\` - 重複行を除いてソート

**データファイルの確認:**
\`\`\`bash
ls -la                          # ファイル一覧を確認
cat cipher_data.txt             # 暗号化データを確認（順序がバラバラ）
cat student_scores.txt          # 学生成績データを確認  
head -5 inventory_data.txt      # 在庫データの先頭を確認
cat events_log.txt              # イベントログを確認
cat numbers.txt                 # 数値データを確認
\`\`\`

**ソート練習:**
\`\`\`bash
# 基本的なソート
sort student_scores.txt              # アルファベット順（辞書順）
sort -n numbers.txt                  # 数値順ソート
sort -nr numbers.txt                 # 数値逆順ソート

# 区切り文字とフィールド指定
sort -t',' -k2 student_scores.txt    # 成績で辞書順ソート（85, 92など文字として）
sort -t',' -k2n student_scores.txt   # 成績で数値順ソート（85 < 92）
sort -t',' -k3 student_scores.txt    # 科目でソート
sort -t',' -k1 inventory_data.txt    # アイテムIDでソート
\`\`\`

**フラグの発見:**
\`\`\`bash
# cipher_data.txtをソートして文字を並べる
sort -t',' -k1 -n cipher_data.txt              # 1列目を数値順ソートでメッセージを復号
sort -t',' -k1 -n cipher_data.txt | cut -d',' -f2  # 2列目の文字だけ取得
sort -t',' -k1 -n cipher_data.txt | cut -d',' -f2 | tr -d '\\n'  # 改行を削除して結合

# student_scores.txtの特殊なエントリをソート
sort student_scores.txt | grep FLAG_PIECE  # フラグのピースを順序よく表示
\`\`\`

**高度なソート:**
\`\`\`bash
# 複数条件でのソート
sort -t',' -k3,3 -k2,2n student_scores.txt  # 科目でソート、次に成績で数値ソート
sort events_log.txt                           # 日付順ソート
sort -t',' -k3,3n inventory_data.txt         # 価格で数値ソート
\`\`\`

**ハッシュ化:**
\`\`\`bash
echo -n \"見つけたフラグ\" | md5
\`\`\`

**ヒント:**
- \`cipher_data.txt\`には暗号化されたフラグが含まれています
- 数値でソートすることで、文字が正しい順序に並びます
- \`cut\`や\`tr\`コマンドと組み合わせて文字列を作成しましょう
- 単純なgrepだけでは正しいフラグは見つかりません - ソートが必須です"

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
    
    echo "Stage 12 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi