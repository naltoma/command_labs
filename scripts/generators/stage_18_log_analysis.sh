#!/usr/bin/env bash
#
# Stage 18 Generator: Log analysis with tail, head, and advanced filtering
# Learning objective: Analyze system logs and extract meaningful information
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="18"
STAGE_NAME="log_analysis"
STAGE_DESCRIPTION="Analyze system logs and extract meaningful information"
COMMAND_FOCUS="tail, head, ログ解析"
DIFFICULTY_LEVEL="上級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for log analysis"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Create a system log file
    cat > "$stage_dir/system.log" << EOF
2024-01-15 08:00:01 [INFO] System startup initiated
2024-01-15 08:00:02 [INFO] Loading kernel modules
2024-01-15 08:00:05 [INFO] Network interface eth0 up
2024-01-15 08:00:08 [INFO] SSH daemon started on port 22
2024-01-15 08:00:10 [INFO] Database service started
2024-01-15 08:00:15 [INFO] Web server started on port 80
2024-01-15 08:15:23 [WARN] High memory usage detected: 85%
2024-01-15 08:30:45 [INFO] User alice logged in via SSH
2024-01-15 08:45:12 [ERROR] Failed to connect to external API
2024-01-15 09:00:33 [INFO] Backup process started
2024-01-15 09:15:44 [WARN] Disk space low on /var partition
2024-01-15 09:30:22 [INFO] User bob logged in via SSH
2024-01-15 09:45:15 [ERROR] Database connection timeout
2024-01-15 10:00:01 [INFO] Hourly maintenance task completed
2024-01-15 10:15:33 [INFO] Security scan completed - no threats found
2024-01-15 10:30:45 [WARN] Unusual network traffic detected
2024-01-15 10:45:22 [INFO] System performance normal
2024-01-15 11:00:11 [INFO] User charlie logged in via web interface
2024-01-15 11:15:44 [ERROR] Permission denied: /etc/shadow
2024-01-15 11:30:22 [INFO] Log rotation completed
2024-01-15 11:45:33 [INFO] FLAG{LOG_ANALYZED:${SESSION_ID}} - Authentication successful
2024-01-15 12:00:01 [INFO] Noon system check completed
2024-01-15 12:15:22 [WARN] CPU temperature high: 78°C
2024-01-15 12:30:45 [INFO] User david logged out
2024-01-15 12:45:11 [ERROR] Network timeout on external service
2024-01-15 13:00:33 [INFO] Afternoon backup started
EOF

    # Create an access log file
    cat > "$stage_dir/access.log" << EOF
192.168.1.100 - alice [15/Jan/2024:08:30:45 +0000] "GET /index.html HTTP/1.1" 200 1234 "-" "Mozilla/5.0"
192.168.1.101 - bob [15/Jan/2024:08:31:12 +0000] "POST /login HTTP/1.1" 401 512 "-" "curl/7.68.0"
192.168.1.102 - charlie [15/Jan/2024:08:32:23 +0000] "GET /admin HTTP/1.1" 403 256 "-" "Mozilla/5.0"
192.168.1.103 - - [15/Jan/2024:08:33:45 +0000] "GET /robots.txt HTTP/1.1" 404 128 "-" "GoogleBot"
192.168.1.104 - alice [15/Jan/2024:08:35:12 +0000] "GET /dashboard HTTP/1.1" 200 2048 "-" "Mozilla/5.0"
192.168.1.101 - bob [15/Jan/2024:08:36:33 +0000] "POST /login HTTP/1.1" 200 1024 "-" "curl/7.68.0"
192.168.1.105 - - [15/Jan/2024:08:37:44 +0000] "GET /api/data HTTP/1.1" 500 64 "-" "python-requests"
192.168.1.106 - david [15/Jan/2024:08:38:22 +0000] "GET /profile HTTP/1.1" 200 1536 "-" "Mozilla/5.0"
192.168.1.107 - - [15/Jan/2024:08:39:55 +0000] "GET /flag HTTP/1.1" 200 128 "-" "wget/1.20.3"
192.168.1.108 - eve [15/Jan/2024:08:40:11 +0000] "POST /upload HTTP/1.1" 413 0 "-" "Mozilla/5.0"
192.168.1.109 - - [15/Jan/2024:08:41:33 +0000] "GET /health HTTP/1.1" 200 32 "-" "monitoring/1.0"
192.168.1.110 - frank [15/Jan/2024:08:42:44 +0000] "DELETE /api/user/123 HTTP/1.1" 204 0 "-" "curl/7.68.0"
EOF

    # Create an error log file
    cat > "$stage_dir/error.log" << EOF
[Mon Jan 15 08:45:12 2024] [error] [client 192.168.1.101] File does not exist: /var/www/html/missing.html
[Mon Jan 15 09:15:33 2024] [warn] [client 192.168.1.102] Invalid request method: PATCH
[Mon Jan 15 09:45:22 2024] [error] [client 192.168.1.103] Authentication failed for user: testuser
[Mon Jan 15 10:15:44 2024] [error] [client 192.168.1.104] Database connection failed: Connection refused
[Mon Jan 15 10:45:11 2024] [warn] [client 192.168.1.105] Rate limit exceeded for IP: 192.168.1.105
[Mon Jan 15 11:15:22 2024] [error] [client 192.168.1.106] Permission denied accessing: /admin/config
[Mon Jan 15 11:45:33 2024] [info] [client 192.168.1.107] Session created for user: admin
[Mon Jan 15 12:15:44 2024] [error] [client 192.168.1.108] SSL handshake failed
[Mon Jan 15 12:45:22 2024] [warn] [client 192.168.1.109] Slow query detected: SELECT * FROM large_table
[Mon Jan 15 13:15:11 2024] [error] [client 192.168.1.110] Memory allocation failed
EOF

    # Create application log with multiple log levels
    cat > "$stage_dir/application.log" << EOF
2024-01-15T08:00:00Z DEBUG Starting application initialization
2024-01-15T08:00:01Z INFO Application version 1.2.3 starting
2024-01-15T08:00:02Z INFO Configuration loaded from config.yaml
2024-01-15T08:00:03Z DEBUG Database connection pool initialized
2024-01-15T08:00:05Z INFO HTTP server listening on port 8080
2024-01-15T08:00:10Z DEBUG First request received
2024-01-15T08:05:22Z WARN Cache miss for key: user_sessions
2024-01-15T08:10:33Z ERROR Failed to process payment: Invalid card number
2024-01-15T08:15:44Z INFO User registration successful: user_id=12345
2024-01-15T08:20:11Z DEBUG Session cleanup completed
2024-01-15T08:25:22Z WARN API rate limit approaching: 80% of quota used
2024-01-15T08:30:33Z INFO Background job completed: email_notifications
2024-01-15T08:35:44Z ERROR External service unavailable: payment_gateway
2024-01-15T08:40:55Z DEBUG Memory usage: 512MB/2GB
2024-01-15T08:45:11Z FATAL System out of memory - shutting down gracefully
EOF

    # Create log analysis instructions
    cat > "$stage_dir/log_analysis_guide.txt" << EOF
Log Analysis Exercise
=====================

Available log files:
1. system.log      - System events and service messages
2. access.log      - Web server access logs (Apache/Nginx format)
3. error.log       - Web server error logs
4. application.log - Application-specific logs with different levels

Your mission:
- Analyze the logs to find patterns and anomalies
- Extract the hidden flag from system.log
- Practice using tail, head, grep, awk, and other log analysis tools

Common log analysis tasks:
- Find error messages
- Count requests by IP address
- Identify authentication failures
- Monitor system resource warnings
- Extract timestamps for specific events

Flag location: Hidden in system.log among authentication messages
EOF

    log "Created comprehensive log files for analysis"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ18では、**ログ解析とシステム監視**について学習します。\`tail\`、\`head\`、および高度なフィルタリングツールを使って、システムログから重要な情報を抽出し、隠されたフラグを発見しましょう。実際のシステム運用で必須のスキルです。"

    local clear_conditions="ログ解析ツールを使用して、システムログからフラグを発見してください。

見つけたフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo \"ハッシュ値\" > session/18.txt
\`\`\`"

    local hints="**基本的なログ解析コマンド:**
- \`tail -n 20 file\` - ファイルの最後20行を表示
- \`head -n 10 file\` - ファイルの最初10行を表示
- \`tail -f file\` - リアルタイムでファイル末尾を監視
- \`less file\` - ページ送りでファイル内容を表示
- \`grep pattern file\` - パターンマッチした行を抽出

**ログファイルの確認:**
\`\`\`bash
cat log_analysis_guide.txt           # 解析ガイドを確認
ls -la *.log                         # 利用可能なログファイル一覧
wc -l *.log                          # 各ログファイルの行数
\`\`\`

**基本的なログ表示:**
\`\`\`bash
# ファイルの先頭と末尾を確認
head system.log                      # 最初の10行
tail system.log                      # 最後の10行
head -5 access.log                   # 最初の5行
tail -15 error.log                   # 最後の15行
\`\`\`

**パターン検索とフィルタリング:**
\`\`\`bash
# エラーメッセージを検索
grep \"ERROR\" system.log
grep \"error\" error.log
grep -i \"error\" application.log      # 大文字小文字を区別しない

# 特定の時間範囲を抽出
grep \"11:45\" system.log              # 11:45の時刻を含む行
grep \"2024-01-15 11:\" system.log     # 11時台の全ログ

# フラグを検索
grep \"FLAG\" system.log
grep \"FLAG{\" *.log                   # 全ログファイルからフラグ検索
\`\`\`

**ログレベル別分析:**
\`\`\`bash
# システムログのレベル別カウント
grep -c \"INFO\" system.log
grep -c \"WARN\" system.log  
grep -c \"ERROR\" system.log

# 警告とエラーのみ表示
grep -E \"\\[WARN\\]|\\[ERROR\\]\" system.log
\`\`\`

**アクセスログ解析:**
\`\`\`bash
# IPアドレス別アクセス数
awk '{print \$1}' access.log | sort | uniq -c | sort -nr

# ステータスコード別集計
awk '{print \$9}' access.log | sort | uniq -c

# エラーレスポンス（4xx, 5xx）のみ
awk '\$9 >= 400' access.log

# 特定のユーザーのアクセス
grep \"alice\" access.log
\`\`\`

**時系列分析:**
\`\`\`bash
# 時間順でソート
sort system.log                      # アルファベット順（時刻含む）

# 特定期間のログ抽出
sed -n '/08:30:00/,/09:30:00/p' system.log

# 最新のエラーメッセージ
grep \"ERROR\" system.log | tail -5
\`\`\`

**高度なログ解析:**
\`\`\`bash
# 複数条件での検索
grep -E \"alice|bob\" access.log       # aliceまたはbob
grep \"ERROR\" system.log | grep -v \"timeout\" # ERRORを含むがtimeoutを含まない

# ログ統計
awk '/INFO/ {info++} /WARN/ {warn++} /ERROR/ {error++} END {print \"INFO:\", info, \"WARN:\", warn, \"ERROR:\", error}' system.log

# 認証関連ログ
grep -i \"auth\\|login\\|session\" system.log
\`\`\`

**リアルタイム監視（参考）:**
\`\`\`bash
# ファイル変更をリアルタイム監視
tail -f system.log                   # 新しい行を自動表示

# 複数ファイルを同時監視
tail -f system.log access.log

# 特定パターンをリアルタイム監視
tail -f system.log | grep \"ERROR\"
\`\`\`

**ハッシュ化:**
\`\`\`bash
echo -n \"見つけたフラグ\" | md5
\`\`\`

**ヒント:**
- フラグは \`system.log\` の認証成功メッセージに含まれています
- 時刻 \"11:45\" 付近のログエントリを調べてください
- 「Authentication successful」というメッセージを探してみましょう
- grepを使って効率的にフラグパターンを検索できます"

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
    
    echo "Stage 18 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi