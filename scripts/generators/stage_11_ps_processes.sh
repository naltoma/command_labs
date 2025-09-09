#!/usr/bin/env bash
#
# Stage 11 Generator: Process management with ps command
# Learning objective: Monitor and analyze system processes using ps
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="11"
STAGE_NAME="ps_processes"
STAGE_DESCRIPTION="Monitor and analyze system processes using ps"
COMMAND_FOCUS="ps, pgrep (プロセス管理・監視)"
DIFFICULTY_LEVEL="中級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for process management"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Create a background process script that includes the flag
    cat > "$stage_dir/hidden_service.sh" << EOF
#!/bin/bash
# Hidden service that contains the flag
# This script will run in the background for ps practice
# Flag passed as argument to be visible in ps output
FLAG="\$1"
echo "Hidden service started with flag: \$FLAG"
while true; do
    sleep 30
    echo "Hidden service heartbeat: \$(date)" 
done
EOF
    chmod +x "$stage_dir/hidden_service.sh"

    # Create a process starter script
    cat > "$stage_dir/start_processes.sh" << EOF
#!/bin/bash
echo "Starting background processes for ps practice..."

# Start the hidden service in background with flag as argument
nohup ./hidden_service.sh "FLAG{PROCESS_CONTROLLED:${SESSION_ID}}" >/dev/null 2>&1 &
HIDDEN_PID=\$!
echo "Started hidden service with PID: \$HIDDEN_PID"

# Start some dummy processes
nohup sleep 300 >/dev/null 2>&1 &
SLEEP1_PID=\$!
echo "Started sleep process 1 with PID: \$SLEEP1_PID"

nohup sleep 600 >/dev/null 2>&1 &  
SLEEP2_PID=\$!
echo "Started sleep process 2 with PID: \$SLEEP2_PID"

# Save PIDs for cleanup
echo \$HIDDEN_PID > .hidden_service_pid
echo \$SLEEP1_PID > .sleep1_pid
echo \$SLEEP2_PID > .sleep2_pid

echo ""
echo "Background processes started successfully!"
echo "Use 'ps' commands to find the hidden flag."
echo "Use './cleanup_processes.sh' when done to clean up."
EOF
    chmod +x "$stage_dir/start_processes.sh"

    # Create a cleanup script
    cat > "$stage_dir/cleanup_processes.sh" << EOF
#!/bin/bash
echo "Cleaning up background processes..."

if [[ -f .hidden_service_pid ]]; then
    PID=\$(cat .hidden_service_pid)
    if kill \$PID 2>/dev/null; then
        echo "Stopped hidden service (PID: \$PID)"
    fi
    rm -f .hidden_service_pid
fi

if [[ -f .sleep1_pid ]]; then
    PID=\$(cat .sleep1_pid)
    if kill \$PID 2>/dev/null; then
        echo "Stopped sleep process 1 (PID: \$PID)"
    fi
    rm -f .sleep1_pid
fi

if [[ -f .sleep2_pid ]]; then
    PID=\$(cat .sleep2_pid)
    if kill \$PID 2>/dev/null; then
        echo "Stopped sleep process 2 (PID: \$PID)"
    fi
    rm -f .sleep2_pid
fi

# Clean up any remaining processes
pkill -f "hidden_service.sh" 2>/dev/null || true
pkill -f "sleep 300" 2>/dev/null || true
pkill -f "sleep 600" 2>/dev/null || true

echo "Cleanup completed!"
EOF
    chmod +x "$stage_dir/cleanup_processes.sh"

    # Create exercise guide
    cat > "$stage_dir/exercise_guide.txt" << EOF
Process Management Exercise Guide
================================

This lab teaches you to use ps commands with real running processes.

Steps:
1. Run './start_processes.sh' to start background processes
2. Use various ps commands to explore running processes
3. Find the hidden flag in one of the process commands
4. Run './cleanup_processes.sh' when finished

The flag is embedded in the command line of one of the background processes.
You'll need to use ps with appropriate options to see full command lines.
EOF

    log "Created realistic process management exercise"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ11では、**実際のプロセス管理**について学習します。\`ps\`コマンドを使って実際のシステムプロセスを監視・分析し、隠されたフラグを見つけましょう。このステージでは、実際にバックグラウンドプロセスを起動して実践的な演習を行います。"

    local clear_conditions="実際のプロセスを起動・分析して、フラグを見つけてください。

**重要**: 演習後は必ず\`./cleanup_processes.sh\`でプロセスをクリーンアップしてください。

見つけたフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo \"ハッシュ値\" > session/11.txt
\`\`\`"

    local hints="**演習の流れ:**
1. \`./start_processes.sh\` でバックグラウンドプロセスを開始
2. 各種\`ps\`コマンドでプロセスを分析
3. フラグを含むプロセスを発見
4. \`./cleanup_processes.sh\` でプロセスをクリーンアップ

**基本的なpsコマンド:**
- \`ps\` - 現在のセッションのプロセス表示
- \`ps aux\` - 全ユーザーの全プロセス表示
- \`ps -ef\` - 完全なコマンドライン表示
- \`ps -f\` - フル形式のプロセス情報
- \`pgrep -f pattern\` - コマンドライン全体でプロセス検索

**プロセス分析の実践:**
\`\`\`bash
# まずは演習ガイドを確認
cat exercise_guide.txt

# バックグラウンドプロセスを開始
./start_processes.sh

# 様々なpsコマンドを試す
ps                              # 自分のプロセスを表示
ps aux                          # 全プロセスを表示
ps -ef                          # 完全なコマンドライン表示
ps -ef | grep hidden_service    # hidden_serviceプロセスを検索
ps -u \$(whoami)                # 自分のプロセスのみ表示
\`\`\`

**フラグの検索:**
\`\`\`bash
# プロセス中からフラグを検索
ps -ef | grep FLAG              # コマンドラインからFLAGを検索
ps aux | grep CONTROLLED        # 関連キーワードで検索
pgrep -f \"FLAG{\"               # フラグパターンでプロセス検索
\`\`\`

**プロセス情報の見方:**
- PID: プロセスID
- PPID: 親プロセスID  
- %CPU: CPU使用率
- %MEM: メモリ使用率
- COMMAND/CMD: 実行コマンドライン
- USER: プロセス所有者

**クリーンアップ:**
\`\`\`bash
# 必ず演習後にクリーンアップ
./cleanup_processes.sh
\`\`\`

**ハッシュ化:**
\`\`\`bash
echo -n \"見つけたフラグ\" | md5
\`\`\`

**ヒント:**
- フラグはバックグラウンドプロセスのコマンドライン引数に含まれています
- \`ps -ef\`で完全なコマンドラインを表示すると発見しやすいです
- \`hidden_service.sh\`スクリプト内にフラグが埋め込まれています"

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
    
    echo "Stage 11 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi