#!/usr/bin/env bash
#
# Stage 16 Generator: Archive and compression with tar
# Learning objective: Create, extract, and manage archives using tar
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="16"
STAGE_NAME="tar_compression"
STAGE_DESCRIPTION="Create, extract, and manage archives using tar"
COMMAND_FOCUS="tar, gzip, アーカイブ管理"
DIFFICULTY_LEVEL="上級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for archive management"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Create nested directory structure for archiving
    mkdir -p "$stage_dir/project/src/main"
    mkdir -p "$stage_dir/project/src/test"
    mkdir -p "$stage_dir/project/docs"
    mkdir -p "$stage_dir/project/config"
    mkdir -p "$stage_dir/backup_files"
    
    # Create various files in the project structure
    cat > "$stage_dir/project/README.md" << EOF
# Project Documentation
This is a sample project for tar compression exercises.
EOF

    cat > "$stage_dir/project/src/main/app.py" << EOF
#!/usr/bin/env python3
print("Hello, World!")
EOF

    cat > "$stage_dir/project/src/test/test_app.py" << EOF
import unittest
class TestApp(unittest.TestCase):
    def test_basic(self):
        self.assertTrue(True)
EOF

    cat > "$stage_dir/project/docs/manual.txt" << EOF
User Manual
===========
This is a user manual for the application.
EOF

    cat > "$stage_dir/project/config/settings.conf" << EOF
debug=true
port=8080
host=localhost
EOF

    # Create a hidden archive that contains the flag
    mkdir -p "$stage_dir/temp_flag_dir"
    cat > "$stage_dir/temp_flag_dir/secret_flag.txt" << EOF
CONFIDENTIAL ARCHIVE CONTENT
============================
This file was successfully extracted from an archive.
FLAG{ARCHIVE_EXTRACTED:${SESSION_ID}}
Archive extraction completed successfully.
EOF
    
    # Create the archive with the flag (this will be provided to students)
    (cd "$stage_dir" && tar -czf secret_archive.tar.gz temp_flag_dir/)
    rm -rf "$stage_dir/temp_flag_dir/"
    
    # Create multiple archives for practice
    (cd "$stage_dir/project" && tar -cf ../project_backup.tar .)
    (cd "$stage_dir/project" && tar -czf ../project_compressed.tar.gz .)
    
    # Create a partially corrupted archive (simulation)
    cat > "$stage_dir/archive_info.txt" << EOF
Archive Information
===================

Available archives in this directory:
- project_backup.tar          (uncompressed tar archive)
- project_compressed.tar.gz   (gzip compressed tar archive)  
- secret_archive.tar.gz       (contains hidden flag)

Instructions:
1. Practice extracting and creating archives
2. Find the archive containing the flag
3. Extract the flag from the correct archive

Note: The flag is contained in one of the provided archives.
Use tar commands to explore and extract the contents.
EOF

    log "Created project structure and archives"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ16では、**アーカイブとデータ圧縮**について学習します。\`tar\`コマンドを使って、ファイルやディレクトリをアーカイブ化・展開し、隠されたフラグを含むアーカイブを発見して展開しましょう。tarは重要なバックアップ・配布手段です。"

    local clear_conditions="tarコマンドを使って適切なアーカイブを見つけ、展開してフラグを発見してください。

見つけたフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo \"ハッシュ値\" > session/16.txt
\`\`\`"

    local hints="**基本的なtarコマンド:**
- \`tar -cf archive.tar files\` - アーカイブ作成
- \`tar -xf archive.tar\` - アーカイブ展開
- \`tar -tf archive.tar\` - アーカイブ内容確認
- \`tar -czf archive.tar.gz files\` - gzip圧縮アーカイブ作成
- \`tar -xzf archive.tar.gz\` - gzip圧縮アーカイブ展開

**アーカイブの確認:**
\`\`\`bash
ls -la *.tar*                        # 利用可能なアーカイブファイルを確認
file *.tar*                          # ファイル形式を確認
cat archive_info.txt                 # アーカイブ情報を確認
\`\`\`

**アーカイブ内容の調査:**
\`\`\`bash
tar -tf project_backup.tar           # 無圧縮アーカイブの内容一覧
tar -tzf project_compressed.tar.gz   # gzip圧縮アーカイブの内容一覧
tar -tzf secret_archive.tar.gz       # 秘密アーカイブの内容確認
\`\`\`

**アーカイブの展開:**
\`\`\`bash
# テストディレクトリを作成して安全に展開
mkdir test_extract
cd test_extract
tar -xf ../project_backup.tar        # 無圧縮アーカイブを展開

# gzip圧縮アーカイブの展開
mkdir extract_compressed  
cd extract_compressed
tar -xzf ../project_compressed.tar.gz

# 秘密アーカイブの展開
mkdir extract_secret
cd extract_secret  
tar -xzf ../secret_archive.tar.gz
\`\`\`

**アーカイブ作成の練習:**
\`\`\`bash
# プロジェクトディレクトリをアーカイブ
tar -cf my_backup.tar project/

# 圧縮してアーカイブ
tar -czf my_compressed.tar.gz project/

# 特定のファイルのみアーカイブ
tar -czf docs_only.tar.gz project/docs/
\`\`\`

**高度なtar操作:**
\`\`\`bash
# 詳細表示で展開
tar -xvzf archive.tar.gz

# 特定のディレクトリに展開
tar -xzf archive.tar.gz -C /target/directory

# アーカイブから特定のファイルのみ抽出
tar -xzf archive.tar.gz path/to/specific/file

# アーカイブサイズの確認
du -h *.tar*
\`\`\`

**フラグの探索:**
\`\`\`bash
# 各アーカイブをチェック
tar -tzf secret_archive.tar.gz | grep -i flag
tar -tzf secret_archive.tar.gz | grep -i secret

# 抽出したファイル内を検索
find extracted_directory -name \"*flag*\" -type f
grep -r \"FLAG{\" extracted_directory/
\`\`\`

**ハッシュ化:**
\`\`\`bash
echo -n \"見つけたフラグ\" | md5
\`\`\`

**ヒント:**
- フラグは\`secret_archive.tar.gz\`に含まれています
- アーカイブを安全な場所に展開してから内容を調査しましょう
- \`tar -tzf\`でアーカイブ内容を事前確認できます
- 展開後は\`find\`や\`grep\`を使ってフラグを検索してください"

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
    
    echo "Stage 16 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi