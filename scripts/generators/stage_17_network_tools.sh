#!/usr/bin/env bash
#
# Stage 17 Generator: Network tools - curl and wget
# Learning objective: Download and interact with web resources using curl/wget
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="17"
STAGE_NAME="network_tools"
STAGE_DESCRIPTION="Download and interact with web resources using curl/wget"
COMMAND_FOCUS="curl, wget (ネットワークツール)"
DIFFICULTY_LEVEL="上級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for network tools"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Create a simple HTTP server simulation file
    cat > "$stage_dir/urls_to_fetch.txt" << EOF
# Network Tools Exercise - URLs to fetch
# Note: These are example URLs for learning curl/wget syntax
# In this exercise, we'll use local files to simulate network responses

Local file simulations:
- response_200.txt    (simulates successful HTTP response)
- response_404.txt    (simulates not found response)  
- api_data.json       (simulates API response)
- flag_endpoint.html  (simulates web page with flag)

Practice URLs (examples for reference):
- https://httpbin.org/get
- https://httpbin.org/json
- https://httpbin.org/status/200
- https://httpbin.org/status/404
EOF

    # Create simulated HTTP responses
    cat > "$stage_dir/response_200.txt" << EOF
HTTP/1.1 200 OK
Content-Type: text/plain
Content-Length: 85

Success! This simulates a successful HTTP response.
Server is responding normally.
Status: OK
EOF

    cat > "$stage_dir/response_404.txt" << EOF
HTTP/1.1 404 Not Found
Content-Type: text/plain
Content-Length: 47

Error 404: The requested resource was not found.
EOF

    cat > "$stage_dir/api_data.json" << EOF
{
  "status": "success",
  "data": {
    "user_id": 12345,
    "username": "student",
    "session": "${SESSION_ID}",
    "permissions": ["read", "execute"],
    "flag_location": "/flag_endpoint.html"
  },
  "message": "API response successful"
}
EOF

    cat > "$stage_dir/flag_endpoint.html" << EOF
<!DOCTYPE html>
<html>
<head>
    <title>Secret Flag Page</title>
</head>
<body>
    <h1>Congratulations!</h1>
    <p>You have successfully accessed the flag endpoint.</p>
    <div class="flag-container">
        <p><strong>FLAG{NETWORK_ACCESSED:${SESSION_ID}}</strong></p>
    </div>
    <p>This flag was retrieved using network tools.</p>
</body>
</html>
EOF

    # Create download practice files
    cat > "$stage_dir/download_instructions.txt" << EOF
Download Exercise Instructions
==============================

This stage simulates network operations using local files.
In real scenarios, you would use curl/wget to interact with web servers.

Local Files for Practice:
1. response_200.txt - Simulates successful HTTP GET
2. api_data.json - Simulates JSON API response
3. flag_endpoint.html - Contains the hidden flag

Tasks:
1. Use curl-like operations to "fetch" these files
2. Parse JSON data to find flag location
3. Extract flag from the HTML response
EOF

    log "Created network simulation files"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ17では、**ネットワークツール**について学習します。\`curl\`や\`wget\`などのコマンドを使ってWebリソースにアクセスし、APIレスポンスを処理して隠されたフラグを発見しましょう。このステージでは、ローカルファイルでネットワーク操作をシミュレートします。"

    local clear_conditions="ネットワークツールの使い方を学び、シミュレートされたWebレスポンスからフラグを発見してください。

見つけたフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo \"ハッシュ値\" > session/17.txt
\`\`\`"

    local hints="**基本的なcurl/wgetコマンド:**
- \`curl URL\` - URL の内容を取得
- \`curl -o file URL\` - URL の内容をファイルに保存
- \`wget URL\` - URL からファイルをダウンロード
- \`curl -H \"Header: value\" URL\` - カスタムヘッダーで リクエスト
- \`curl -X POST -d \"data\" URL\` - POST リクエスト送信

**ローカルファイルでの練習:**
\`\`\`bash
cat urls_to_fetch.txt                # 練習用URL一覧を確認
cat download_instructions.txt        # ダウンロード指示を確認
ls -la *.txt *.json *.html           # 利用可能なファイルを確認
\`\`\`

**シミュレートされたHTTPレスポンスの確認:**
\`\`\`bash
cat response_200.txt                 # 成功レスポンスをシミュレート
cat response_404.txt                 # エラーレスポンスをシミュレート
cat api_data.json                    # JSON APIレスポンス
cat flag_endpoint.html               # HTML ページ（フラグ含む）
\`\`\`

**JSONデータの処理:**
\`\`\`bash
# JSON データから特定の値を抽出
cat api_data.json | grep \"flag_location\"
cat api_data.json | grep -o '\"flag_location\":\"[^\"]*\"'

# jq がある場合（JSON パーサー）
# cat api_data.json | jq '.data.flag_location'
\`\`\`

**HTMLからフラグを抽出:**
\`\`\`bash
# HTML ファイル内のフラグを検索
grep \"FLAG{\" flag_endpoint.html
grep -o \"FLAG{[^}]*}\" flag_endpoint.html

# HTML タグを除去してテキストのみ抽出
sed 's/<[^>]*>//g' flag_endpoint.html | grep \"FLAG{\"
\`\`\`

**実際のcurl/wget使用例（参考）:**
\`\`\`bash
# 基本的な GET リクエスト
curl https://httpbin.org/get

# ヘッダー情報も表示
curl -i https://httpbin.org/get

# ファイルとして保存
curl -o output.html https://example.com

# POST データ送信
curl -X POST -d '{\"key\":\"value\"}' -H \"Content-Type: application/json\" https://httpbin.org/post

# wget でファイルダウンロード
wget https://example.com/file.txt
\`\`\`

**レスポンスの解析:**
\`\`\`bash
# ステータスコードのみ取得
curl -o /dev/null -s -w \"%{http_code}\" https://example.com

# レスポンスヘッダーのみ
curl -I https://example.com

# 詳細情報付きで実行
curl -v https://example.com
\`\`\`

**ハッシュ化:**
\`\`\`bash
echo -n \"見つけたフラグ\" | md5
\`\`\`

**ヒント:**
- このステージではローカルファイルでネットワーク操作をシミュレートしています
- \`api_data.json\`を調べて、フラグの場所のヒントを探してください
- \`flag_endpoint.html\`にフラグが含まれています
- 実際のネットワーク環境では、curlやwgetでWebサーバーからデータを取得します"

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
    
    echo "Stage 17 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi