# Linux Command Learning Labs - Sample Answers

**前提条件**: Session ID `2025` を使用したセットアップを想定  
**重要**: これらの回答例は学習・検証目的のみに使用してください

---

## ステージ01: ls_hidden

### 手動実行例
```bash
# 隠しファイルを表示
ls -a

# .hidden_flag の内容を確認
cat .hidden_flag
# FLAG{HIDDEN_LISTING_OK:2025} が表示される

# フラグをセッションに保存（ステージ01は平文）
echo -n "FLAG{HIDDEN_LISTING_OK:2025}" > ../session/01.txt
```

### ワンライナー例
```bash
cat .hidden_flag > ../session/01.txt
```
**解説**: `cat`でフラグを取得し、直接セッションファイルに保存（ステージ01は平文なのでMD5化不要）

---

## ステージ02: simple_less

### 手動実行例
```bash
# ファイル内容を確認
head simple_document.txt
# または
less simple_document.txt
# (lessでは'q'で終了)

# フラグを確認後、セッションに保存（ステージ02は平文）
echo -n "FLAG{SIMPLE_VIEW_OK:2025}" > ../session/02.txt
```

### ワンライナー例
```bash
echo -n "FLAG{SIMPLE_VIEW_OK:2025}" > ../session/02.txt
```
**解説**: ステージ02はプレーンテキストなので、フラグをそのまま保存（MD5化不要）

---

## ステージ03: complex_less

### 手動実行例
```bash
# 大きなファイル内の42行目を確認
sed -n '42p' large_content.txt

# フラグを発見したらハッシュ化
echo -n "FLAG{COMPLEX_NAV_OK:2025}" | md5 > ../session/03.txt
```

### ワンライナー例
```bash
echo -n "$(sed -n '42p' large_content.txt)" | md5 > ../session/03.txt
```
**解説**: `sed -n '42p'`で42行目を取得し、`echo -n`でMD5化してセッションに保存

---

## ステージ04: tr_convert

### 手動実行例
```bash
# ファイルを確認
cat mixed_text.txt

# tr コマンドで小文字を大文字に変換
cat mixed_text.txt | tr 'a-z' 'A-Z'

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{TEXT_CONVERT_OK:2025}" | md5 > ../session/04.txt
```

### ワンライナー例
```bash
echo -n "$(cat mixed_text.txt | tr 'a-z' 'A-Z' | grep -o 'FLAG{[^}]*}')" | md5 > ../session/04.txt
```
**解説**: `tr`で大文字変換、`grep -o`でフラグ抽出、MD5化してセッションに保存

---

## ステージ05: tr_rot13

### 手動実行例
```bash
# ROT13暗号化されたファイルを確認
cat encrypted_message.txt

# ROT13復号化
cat encrypted_message.txt | tr 'A-Za-z' 'N-ZA-Mn-za-m'

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{ROT13_DECODED:2025}" | md5 > ../session/05.txt
```

### ワンライナー例
```bash
echo -n "$(cat encrypted_message.txt | tr 'A-Za-z' 'N-ZA-Mn-za-m' | grep -o 'FLAG{[^}]*}')" | md5 > ../session/05.txt
```
**解説**: ROT13復号化（各文字を13文字シフト）してフラグを抽出、MD5化

---

## ステージ06: grep_basics

### 手動実行例
```bash
# ファイル内でFLAGを検索
grep "FLAG" *.txt

# log_file_2.txtにフラグが見つかる
grep "FLAG" log_file_2.txt

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{SEARCH_SUCCESS:2025}" | md5 > ../session/06.txt
```

### ワンライナー例
```bash
echo -n "$(grep -o 'FLAG{[^}]*}' log_file_2.txt)" | md5 > ../session/06.txt
```
**解説**: `grep -o`でlog_file_2.txtからフラグパターンのみ抽出、MD5化してセッション保存

---

## ステージ07: grep_recursive

### 手動実行例
```bash
# ディレクトリ内を再帰的に検索
grep -r "FLAG" .

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{RECURSIVE_FOUND:2025}" | md5 > ../session/07.txt
```

### ワンライナー例
```bash
echo -n "$(grep -ro 'FLAG{[^}]*}' . | sed 's/[^:]*://')" | md5 > ../session/07.txt
```
**解説**: `grep -ro`で再帰検索、`sed`でファイル名部分を除去しフラグのみ抽出、MD5化してセッション保存

---

## ステージ08: pipes_simple

### 手動実行例
```bash
# パイプラインでデータ処理
cat numbers.txt | sort -n | tail -5

# アクティビティログからフラグを検索
cat activity.log | grep "FLAG"

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{PIPE_MASTERY:2025}" | md5 > ../session/08.txt
```

### ワンライナー例
```bash
echo -n "$(cat activity.log | grep -o 'FLAG{[^}]*}')" | md5 > ../session/08.txt
```
**解説**: パイプを使ってactivity.logからフラグパターン抽出、MD5化してセッション保存

---

## ステージ09: redirects_basic

### 手動実行例
```bash
# リダイレクトでファイル生成
echo "FLAG" > search_pattern.txt
grep -f search_pattern.txt input_data.txt

# または直接検索
grep "FLAG" input_data.txt

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{REDIRECT_SUCCESS:2025}" | md5 > ../session/09.txt
```

### ワンライナー例
```bash
echo -n "$(grep -o 'FLAG{[^}]*}' input_data.txt)" | md5 > ../session/09.txt
```
**解説**: `grep -o`でinput_data.txtからフラグパターン抽出、MD5化してセッション保存

---

## ステージ10: chmod_basics

### 手動実行例
```bash
# スクリプトに実行権限を付与
chmod +x protected_script.sh

# スクリプトを実行してsecret_data.txtを生成
./protected_script.sh

# 生成されたファイルからフラグを取得
cat secret_data.txt

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{PERMISSION_SET:2025}" | md5 > ../session/10.txt
```

### ワンライナー例
```bash
chmod +x protected_script.sh && ./protected_script.sh && echo -n "$(grep -o 'FLAG{[^}]*}' secret_data.txt)" | md5 > ../session/10.txt
```
**解説**: 権限設定、スクリプト実行、フラグ抽出を連続実行（`&&`で成功時のみ次実行）

---

## ステージ11: ps_processes

### 手動実行例
```bash
# バックグラウンドプロセスを開始
./start_processes.sh

# プロセス一覧でフラグを確認
ps aux | grep FLAG

# フラグを確認後ハッシュ化  
echo -n "FLAG{PROCESS_CONTROLLED:2025}" | md5 > ../session/11.txt

# プロセス停止
./cleanup_processes.sh
```

### ワンライナー例
```bash
./start_processes.sh && echo -n "$(ps aux | grep -o 'FLAG{[^}]*}' | head -1)" | md5 > ../session/11.txt && ./cleanup_processes.sh
```
**解説**: プロセス開始、ps出力からフラグ抽出、MD5化、クリーンアップまで一連実行

---

## ステージ12: sort_basics

### 手動実行例
```bash
# CSVデータを数値順でソート
sort -t',' -k1 -n cipher_data.txt

# ソート後のデータから2列目を抽出
sort -t',' -k1 -n cipher_data.txt | cut -d',' -f2

# 文字を結合してフラグを構築
sort -t',' -k1 -n cipher_data.txt | cut -d',' -f2 | tr -d '\n'

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{DATA_SORTED:2025}" | md5

# セッションに保存  
echo -n "ハッシュ値" > ../session/12.txt
```

### ワンライナー例
```bash
echo -n "$(sort -t',' -k1 -n cipher_data.txt | cut -d',' -f2 | tr -d '\n')" | md5 > ../session/12.txt
```
**解説**: CSV数値ソート、2列目抽出、改行削除で文字列結合、MD5化してセッション保存

---

## ステージ13: find_command

### 手動実行例
```bash
# 隠しファイルを検索
find . -name ".*" -type f

# ログファイルを検索  
find . -name "*.log" -type f

# フラグファイルを発見
find . -path "*/archive/*" -name "*flag*" -type f

# フラグファイルの内容を確認
cat ./logs/archive/.hidden_flag.log

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{FILE_FOUND:2025}" | md5 > ../session/13.txt
```

### ワンライナー例
```bash
echo -n "$(find . -name "*flag*" -exec grep -o 'FLAG{[^}]*}' {} \;)" | md5 > ../session/13.txt
```
**解説**: `find`でフラグファイル検索、`-exec`で各ファイルからフラグ抽出、MD5化

---

## ステージ14: sed_basics

### 手動実行例
```bash
# [ENCODED]タグ内の各部分を抽出
sed -nE 's/.*part1: \[ENCODED\](.+)\[\/ENCODED\].*/\1/p' system_log_raw.txt
sed -nE 's/.*part2: \[ENCODED\](.+)\[\/ENCODED\].*/\1/p' system_log_raw.txt  
sed -nE 's/.*part3: \[ENCODED\](.+)\[\/ENCODED\].*/\1/p' system_log_raw.txt

# 各部分を結合してフラグを構築
# part1: FLAG{TEXT_PROCESSED
# part2: :2025
# part3: }
# 結合: FLAG{TEXT_PROCESSED:2025}

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{TEXT_PROCESSED:2025}" | md5 > ../session/14.txt
```

### ワンライナー例
```bash
echo -n "$(sed -nE 's/.*part1: \[ENCODED\](.+)\[\/ENCODED\].*/\1/p; s/.*part2: \[ENCODED\](.+)\[\/ENCODED\].*/\1/p; s/.*part3: \[ENCODED\](.+)\[\/ENCODED\].*/\1/p' system_log_raw.txt | tr -d '\n')" | md5 > ../session/14.txt
```
**解説**: 複数の`sed`置換パターンで3つの部分を同時抽出、`tr -d '\n'`で改行削除して結合、MD5化

---

## ステージ15: awk_basics

### 手動実行例
```bash
# シンプルログファイルでsecretを検索
awk '/secret/ {print}' simple_log.txt

# secretを含む行の最後の列を抽出
awk '/secret/ {print $NF}' simple_log.txt

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{TEXT_PROCESSED_SUCCESSFUL:2025}" | md5 > ../session/15.txt
```

### ワンライナー例
```bash
echo -n "$(awk '/secret/ {print $NF}' simple_log.txt)" | md5 > ../session/15.txt
```
**解説**: `awk`でsecret行の最終フィールド（`$NF`）を抽出、MD5化してセッション保存

---

## ステージ16: tar_compression

### 手動実行例
```bash
# アーカイブ内容を確認
tar -tzf secret_archive.tar.gz

# テスト用ディレクトリを作成
mkdir extract_test
cd extract_test

# アーカイブを展開
tar -xzf ../secret_archive.tar.gz

# 展開されたファイルからフラグを検索
find . -name "*flag*" -exec cat {} \;

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{ARCHIVE_EXTRACTED:2025}" | md5

# セッションに保存
echo "ハッシュ値" > ../session/16.txt
```

### ワンライナー例
```bash
echo -n "$(tar -xzf secret_archive.tar.gz --to-stdout | grep -o 'FLAG{[^}]*}')" | md5 > ../session/16.txt
```
**解説**: `tar --to-stdout`で標準出力に展開、パイプでフラグ抽出、MD5化

---

## ステージ17: network_tools

### 手動実行例
```bash
# フラグエンドポイントファイルを確認
cat flag_endpoint.html

# HTMLファイルからフラグを検索
grep "FLAG" flag_endpoint.html

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{NETWORK_ACCESSED:2025}" | md5 > ../session/17.txt
```

### ワンライナー例
```bash
echo -n "$(grep -o 'FLAG{[^}]*}' flag_endpoint.html)" | md5 > ../session/17.txt
```
**解説**: `grep -o`でHTMLファイルからフラグパターンのみ抽出、MD5化してセッション保存

---

## ステージ18: log_analysis

### 手動実行例
```bash
# 全ログファイルでフラグを検索
grep "FLAG" *.log

# システムログでフラグを確認
grep "FLAG" system.log

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{LOG_ANALYZED:2025}" | md5 > ../session/18.txt
```

### ワンライナー例
```bash
echo -n "$(grep -o 'FLAG{[^}]*}' system.log)" | md5 > ../session/18.txt
```
**解説**: `grep -o`でsystem.logからフラグパターンのみ抽出、MD5化してセッション保存

---

## ステージ19: system_info

### 手動実行例
```bash
# システム情報を確認
cat system_summary.txt

# ディスク使用量を分析
du -sh test_directories/*/

# システム概要からフラグを検索
grep "FLAG" system_summary.txt

# フラグを確認後、ハッシュを計算してセッションに保存
echo -n "FLAG{SYSTEM_ANALYZED:2025}" | md5 > ../session/19.txt
```

### ワンライナー例
```bash
echo -n "$(grep -o 'FLAG{[^}]*}' system_summary.txt)" | md5 > ../session/19.txt
```
**解説**: `grep -o`でsystem_summary.txtからフラグパターンのみ抽出、MD5化してセッション保存

---

## 全ステージ一括検証

全てのフラグが正しく保存されているかを確認：

```bash
# 全ステージの検証
./grade.sh --all --verbose

# または個別検証
for i in {01..19}; do ./grade.sh $i; done
```

**注意**: 各ステージのフラグは暗号化されているため、適切なコマンドを実行して発見する必要があります。単純な`grep`検索では発見できません（学術的誠実性のため）。