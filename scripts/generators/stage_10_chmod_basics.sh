#!/usr/bin/env bash
#
# Stage 10 Generator: Basic file permissions with chmod
# Learning objective: Understand and modify file permissions using chmod
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="10"
STAGE_NAME="chmod_basics"
STAGE_DESCRIPTION="Understand and modify file permissions using chmod"
COMMAND_FOCUS="chmod, ls -l (ファイル権限管理)"
DIFFICULTY_LEVEL="中級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for file permissions"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Create files with different permissions
    cat > "$stage_dir/readme.txt" << EOF
File Permission Lab
==================

This directory contains several files with different permission settings.
Your task is to understand and modify file permissions to access the hidden flag.

Files in this directory:
- readme.txt (this file) - readable
- protected_script.sh - needs execution permission to generate secret data
- config_file.conf - needs write permission for modifications
- secret_data.txt - will be created when protected_script.sh is executed
EOF

    # Create a script that generates secret_data.txt when executed
    # The flag is constructed dynamically to make it less obvious when reading the script
    cat > "$stage_dir/protected_script.sh" << EOF
#!/bin/bash
echo "Protected script executed successfully!"
echo "Generating secret data file..."

# System information gathering
SYSTEM_ID="\${USER}_\$(hostname)_\$(date +%s)"
FLAG_PREFIX="FLAG"
FLAG_MIDDLE="PERMISSION_SET"
FLAG_SUFFIX="${SESSION_ID}"

# Create secret data with dynamically constructed flag
cat > secret_data.txt << DATA_EOF
CONFIDENTIAL DATA
=================
This file contains sensitive information.

System ID: \$SYSTEM_ID
Access Level: Authorized

Hidden Message: \${FLAG_PREFIX}{\${FLAG_MIDDLE}:\${FLAG_SUFFIX}}

Access requires proper file permissions.
Only authorized users can read this content.
Generated at: \$(date)
DATA_EOF

chmod 600 secret_data.txt  # Set proper permissions on generated file
echo "Secret data file has been generated!"
echo "You can now access secret_data.txt (if you have read permissions)."
EOF
    chmod 644 "$stage_dir/protected_script.sh"  # Remove execute permission initially

    # Create a config file for permission modification exercises
    cat > "$stage_dir/config_file.conf" << EOF
# System Configuration
database_host=localhost
database_port=5432
user_permissions=readonly
admin_access=disabled
EOF
    chmod 444 "$stage_dir/config_file.conf"  # Read-only

    log "Created files with various permission settings"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ10では、**ファイル権限（パーミッション）**について学習します。Linuxでは、各ファイルに読み込み（r）、書き込み（w）、実行（x）の権限が設定されています。\`chmod\`コマンドを使って権限を変更し、隠されたフラグにアクセスしましょう。"

    local clear_conditions="ファイル権限を理解し、適切に変更してフラグにアクセスしてください。

見つけたフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo \"ハッシュ値\" > session/10.txt
\`\`\`"

    local hints="**ファイル権限の基本:**
- \`ls -l\` - 詳細なファイル情報と権限を表示
- 権限表示の読み方: \`rwxrwxrwx\` (所有者/グループ/その他)
- r(read)=4, w(write)=2, x(execute)=1
- 数値での権限指定: 755, 644, 777など

**chmodコマンド:**
\`\`\`bash
chmod 755 filename    # rwxr-xr-x (所有者:全権限, 他:読み込み+実行)
chmod 644 filename    # rw-r--r-- (所有者:読み書き, 他:読み込みのみ)
chmod +x filename     # 実行権限を追加
chmod +r filename     # 読み込み権限を追加
chmod -w filename     # 書き込み権限を削除
\`\`\`

**権限確認と修正の流れ:**
\`\`\`bash
ls -la                        # 全ファイルの権限を確認
cat readme.txt                # 読めるファイルを確認
./protected_script.sh         # 実行権限エラーを確認
chmod +x protected_script.sh  # 実行権限を付与
./protected_script.sh         # スクリプトを実行してsecret_data.txtを生成
cat secret_data.txt           # 生成されたファイルを読み込み
\`\`\`

**権限の種類:**
- **000**: 権限なし
- **644**: 読み書き（所有者）、読み込みのみ（他）
- **755**: 全権限（所有者）、読み込み+実行（他）
- **777**: 全員に全権限（通常は非推奨）

**ハッシュ化:**
\`\`\`bash
echo -n \"見つけたフラグ\" | md5
\`\`\`

**ヒント:**
- まず\`ls -la\`で各ファイルの現在の権限を確認
- \`protected_script.sh\`に実行権限を付与して実行する
- スクリプト実行後に\`secret_data.txt\`が生成される
- 生成されたファイルを読み込んでフラグを取得する"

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
    
    echo "Stage 10 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi