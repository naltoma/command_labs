#!/usr/bin/env bash
#
# Stage 19 Generator: System information with df, du, and system commands
# Learning objective: Gather system information and analyze disk usage
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="19"
STAGE_NAME="system_info"
STAGE_DESCRIPTION="Gather system information and analyze disk usage"
COMMAND_FOCUS="df, du, システム情報取得"
DIFFICULTY_LEVEL="上級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for system information"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Create simulated disk usage information
    cat > "$stage_dir/disk_usage.txt" << EOF
Filesystem      1K-blocks     Used Available Use% Mounted on
/dev/sda1        20971520  8388608  11534336  43% /
/dev/sda2         5242880  1048576   3932160  22% /home  
/dev/sda3         2097152   419430   1572864  22% /var
/dev/sda4         1048576   104857    891699  11% /tmp
tmpfs              524288     2048    520192   1% /dev/shm
/dev/sdb1        10485760  5242880   4718592  53% /mnt/backup
/dev/sdc1         4194304  2097152   1990656  52% /opt/data
EOF

    # Create directory structure with various files for du practice
    mkdir -p "$stage_dir/test_directories/docs/manuals"
    mkdir -p "$stage_dir/test_directories/media/images"
    mkdir -p "$stage_dir/test_directories/media/videos"
    mkdir -p "$stage_dir/test_directories/logs/archive"
    mkdir -p "$stage_dir/test_directories/temp"

    # Create files of various sizes (simulated with different content lengths)
    cat > "$stage_dir/test_directories/docs/readme.txt" << EOF
This is a small text file for disk usage analysis.
It contains basic information about the directory structure.
EOF

    cat > "$stage_dir/test_directories/docs/manual.pdf" << EOF
$(printf 'PDF content simulation: %*s' 1000 '' | tr ' ' 'x')
This simulates a PDF file of moderate size.
Used for testing du command functionality.
EOF

    cat > "$stage_dir/test_directories/media/images/photo1.jpg" << EOF
$(printf 'JPEG data simulation: %*s' 2000 '' | tr ' ' 'y')
Simulated image file content for disk usage testing.
EOF

    cat > "$stage_dir/test_directories/media/videos/movie.mp4" << EOF
$(printf 'MP4 video simulation: %*s' 5000 '' | tr ' ' 'z')
This simulates a large video file for du analysis practice.
Video files typically consume significant disk space.
EOF

    # Create log files
    cat > "$stage_dir/test_directories/logs/system.log" << EOF
2024-01-15 System log entries for disk usage analysis
$(printf 'Log entry %d: System operation completed successfully\n' {1..50})
EOF

    cat > "$stage_dir/test_directories/logs/archive/old.log" << EOF
$(printf 'Archived log entry %d: Historical system data\n' {1..100})
EOF

    # Create system information files
    cat > "$stage_dir/system_summary.txt" << EOF
System Information Summary
==========================
Hostname: linux-lab-server
Kernel: Linux 5.4.0-74-generic
Architecture: x86_64
CPU: Intel(R) Core(TM) i7-8700 @ 3.20GHz
Memory: 16GB RAM
Uptime: 15 days, 8 hours, 42 minutes

Disk Usage Analysis Required:
- Identify largest directories
- Find disk space consumption patterns  
- Locate potential cleanup targets

Hidden flag location: Embedded in system uptime calculation
Flag formula: FLAG{SYSTEM_ANALYZED:${SESSION_ID}}
EOF

    # Create memory information
    cat > "$stage_dir/memory_info.txt" << EOF
              total        used        free      shared  buff/cache   available
Mem:       16777216     8388608     2097152      524288     6291456    7340032
Swap:       2097152           0     2097152

Memory usage breakdown:
- Applications: 8GB
- System buffers: 4GB  
- Cache: 2GB
- Free: 2GB
EOF

    # Create CPU information
    cat > "$stage_dir/cpu_info.txt" << EOF
processor	: 0
vendor_id	: GenuineIntel
cpu family	: 6
model		: 158
model name	: Intel(R) Core(TM) i7-8700 CPU @ 3.20GHz
stepping	: 10
microcode	: 0xea
cpu MHz		: 3200.000
cache size	: 12288 KB
cores		: 6
threads		: 12

Load average: 1.25, 1.50, 1.75 (1, 5, 15 minutes)
EOF

    # Create a system analysis script
    cat > "$stage_dir/analyze_system.sh" << EOF
#!/bin/bash
echo "=== System Analysis Report ==="
echo "Generated on: \$(date)"
echo "Current user: \$(whoami)"
echo "Working directory: \$(pwd)"
echo ""
echo "Disk usage summary:"
echo "Total directories: \$(find test_directories -type d | wc -l)"
echo "Total files: \$(find test_directories -type f | wc -l)"  
echo ""
echo "Flag verification: System analysis completed successfully"
echo "Session ID integrated: ${SESSION_ID}"
EOF
    chmod +x "$stage_dir/analyze_system.sh"

    log "Created system information and test directory structure"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ19では、**システム情報取得とディスク使用量解析**について学習します。\`df\`、\`du\`、およびその他のシステム情報コマンドを使って、システムリソースの状況を把握し、ディスク使用量を分析してフラグを発見しましょう。最終ステージとして、総合的なシステム管理スキルを身につけます。"

    local clear_conditions="システム情報取得ツールを使用して、システムの状態を分析しフラグを発見してください。

見つけたフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo \"ハッシュ値\" > session/19.txt
\`\`\`"

    local hints="**基本的なシステム情報コマンド:**
- \`df -h\` - ディスク使用量を人間が読みやすい形式で表示
- \`du -sh directory\` - ディレクトリの使用量サマリ表示
- \`du -ah directory\` - 全ファイル・ディレクトリの使用量表示
- \`free -h\` - メモリ使用量表示（Linux用、macOSでは利用不可）
- \`vm_stat\` - メモリ統計表示（macOS用）
- \`uptime\` - システム稼働時間と負荷表示

**システム情報ファイルの確認:**
\`\`\`bash
cat system_summary.txt               # システム概要を確認
cat memory_info.txt                  # メモリ情報を確認
cat cpu_info.txt                     # CPU情報を確認
cat disk_usage.txt                   # ディスク使用量データ
./analyze_system.sh                  # システム分析スクリプト実行
\`\`\`

**ディスク使用量の確認:**
\`\`\`bash
# シミュレートされたdf出力を確認
cat disk_usage.txt                   # ファイルシステム使用量

# 実際のdfコマンド（参考）
df -h                                # 人間が読みやすい形式
df -i                                # inode使用量
df -T                                # ファイルシステムタイプ表示
\`\`\`

**ディレクトリ使用量解析:**
\`\`\`bash
# テストディレクトリの使用量確認
du -sh test_directories               # 全体サイズ
du -sh test_directories/*            # 第1レベルディレクトリサイズ
du -ah test_directories | head -10   # 詳細リスト（上位10件）

# 使用量順でソート
du -ah test_directories | sort -hr   # 人間が読みやすい形式でソート
du -a test_directories | sort -nr    # 数値でソート
\`\`\`

**最大ファイル・ディレクトリの特定:**
\`\`\`bash
# 最も大きいファイル/ディレクトリを見つける
du -ah test_directories | sort -hr | head -5

# 特定サイズ以上のファイルを検索
find test_directories -type f -size +1k  # 1KB以上のファイル

# 各ディレクトリの詳細分析
du -h test_directories/media          # mediaディレクトリの使用量
du -h test_directories/logs           # logsディレクトリの使用量
\`\`\`

**システム情報の収集:**
\`\`\`bash
# システム概要
uname -a                             # カーネル情報
hostname                             # ホスト名
whoami                               # 現在のユーザー
pwd                                  # 現在のディレクトリ

# リソース情報
uptime                               # 稼働時間と負荷
free -h                              # メモリ使用量（Linux用、macOSでは利用不可）
vm_stat                              # macOS用メモリ情報
lscpu                                # CPU詳細情報（Linux用、macOSでは利用不可）
sysctl -n machdep.cpu.brand_string   # macOS用CPU情報
\`\`\`

**ディスク容量の監視:**
\`\`\`bash
# 使用率の高いファイルシステムを特定
awk 'NR>1 && \$5+0 > 50 {print \$0}' disk_usage.txt  # 50%以上使用

# 特定マウントポイントの確認
grep \"/var\" disk_usage.txt          # /var パーティション
grep \"/home\" disk_usage.txt         # /home パーティション
\`\`\`

**ファイル統計:**
\`\`\`bash
# ファイル数とディレクトリ数の集計
find test_directories -type f | wc -l    # ファイル数
find test_directories -type d | wc -l    # ディレクトリ数

# ファイル種別ごとの統計
find test_directories -name \"*.txt\" | wc -l   # テキストファイル数
find test_directories -name \"*.log\" | wc -l   # ログファイル数
\`\`\`

**システム分析レポート作成:**
\`\`\`bash
# 総合分析情報
echo \"=== Disk Usage Report ===\"
du -sh test_directories/*
echo \"\"
echo \"=== File Count by Type ===\"
find test_directories -name \"*.txt\" | wc -l | awk '{print \"Text files: \" \$1}'
find test_directories -name \"*.log\" | wc -l | awk '{print \"Log files: \" \$1}'
\`\`\`

**ハッシュ化:**
\`\`\`bash
echo -n \"見つけたフラグ\" | md5
\`\`\`

**ヒント:**
- フラグは \`system_summary.txt\` に記載されています
- システム概要の「Flag formula」の部分を確認してください
- フラグ形式は \`FLAG{SYSTEM_ANALYZED:SESSION_ID}\` です
- \`./analyze_system.sh\` を実行してシステム分析を完了させましょう
- これが最終ステージです - 今まで学んだコマンドの総合活用を試してください！"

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
    
    echo "Stage 19 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi