#!/usr/bin/env bash
set -euo pipefail

# ------------------------------
# Usage & Session
# ------------------------------
SESSION="${1:-}"
if [[ -z "${SESSION}" ]]; then
  echo "Usage: bash setup_linux_labs.sh <session-id>"
  echo "例: bash setup_linux_labs.sh 2025hoge"
  exit 1
fi

# ------------------------------
# Paths
# ------------------------------
ROOT="$(pwd)/labs"
STAGE_DIR="$ROOT"
SESSION_DIR="$ROOT/session"
rm -rf "$ROOT"; mkdir -p "$ROOT" "$SESSION_DIR"

# ------------------------------
# Helpers
# ------------------------------
py_md5() {
  python3 - "$1" <<'PY'
import sys,hashlib
print(hashlib.md5(sys.argv[1].encode()).hexdigest())
PY
}

flag_plain() { # stage01-02 用（平文）
  local token="$1"
  echo "FLAG{${token}:${SESSION}}"
}

flag_hashed() { # stage03以降（ハッシュ化）
  local token="$1"
  local h
  h="$(py_md5 "${token}:${SESSION}")"
  echo "FLAG{${h}}"
}

write_file() { # path, content
  mkdir -p "$(dirname "$1")"
  printf "%s" "$2" > "$1"
}

write_md() { # path, heredoc
  mkdir -p "$(dirname "$1")"
  cat >"$1"
}

make_stage() { # num name
  local n="$1" ; local name="$2"
  local d
  d="$(printf "%s/%02d_%s" "$STAGE_DIR" "$n" "$name")"
  mkdir -p "$d"
  echo "$d"
}

# 共通: ルートにセッションを記録（ps/kill等の動的課題が参照）
write_file "$ROOT/.session" "$SESSION"

# ------------------------------
# Root README（ゲーム説明）
# ------------------------------
write_md "$ROOT/README.md" <<EOF
# Linuxコマンド演習ゲーム

## 目的
- **各ステージでフラグ（FLAG）となる文字列を発見**し、正しく提出することでクリアします。
- ステージ03以降のフラグは**ハッシュ化**（\`FLAG{<md5>}\`）されています。コマンドの使い方を学ぶ過程でフラグにたどり着きます。

## はじめかた
1. **カレントディレクトリを \`labs/\` に移動**します。  
   例: \`cd labs\`
2. **提出フォルダを作成**します（本教材では \`labs/session/\` を使用）。  
   例: \`mkdir -p session\`
   なお、既に作成されている場合にはそのまま利用してください。

## ステージの進め方（共通ルール）
(1) 各ステージのディレクトリへ移動し、**README.md**の「状況」「クリア条件」「ヒント」を読みます。  
(2) **フラグを見つけたら**、\`labs/session/\` に **ステージ番号のテキストファイル**で保存します。  
    - 例（ステージ01のフラグが \`FLAG{HIDDEN_LISTING_OK:${SESSION}}\` の場合）:
      \`\`\`bash
      cd labs
      echo 'FLAG{HIDDEN_LISTING_OK:${SESSION}}' > session/01.txt
      \`\`\`
    - **正しく保存されたか確認**:
      \`\`\`bash
      cat session/01.txt
      \`\`\`
(3) **採点**：\`labs\` ディレクトリで \`./grade.sh\` を実行すると、提出の正誤が確認できます。正しければ次へ進みましょう。

## 例：最初の動き
\`\`\`bash
cd labs
mkdir -p session
cd 01_ls_hidden
less README.md
# => 指示どおりにフラグを探す
# 見つかったら保存
echo 'FLAG{HIDDEN_LISTING_OK:${SESSION}}' > ../session/01.txt
cd ..
./grade.sh
\`\`\`

> 重要: ステージ03以降は \`FLAG{<md5>}\` 形式です。見た目が似ていても**完全一致**で採点されます。
EOF

# ------------------------------
# grade.sh（厳密一致、初期化時に生成＆実行）
# ------------------------------
write_md "$ROOT/grade.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
SESSION="$(cat "$ROOT/.session")"
SESSION_DIR="$ROOT/session"

py_md5() {
  python3 - "$1" <<'PY'
import sys,hashlib
print(hashlib.md5(sys.argv[1].encode()).hexdigest())
PY
}

# 期待値の定義:
#  01,02: 平文 FLAG{TOKEN:SESSION}
#  03以降: FLAG{ md5(TOKEN:SESSION) }
#  12: 特例（ローカルファイルのanswer.md5に書かれたハッシュをFLAG化して比較）
expect_flag() {
  local idx="$1"
  local token=""
  case "$idx" in
    01) token="HIDDEN_LISTING_OK" ;;
    02) token="LESS_OR_HEAD_EASY_OK" ;;
    03) token="EXEC_BIT_SET" ;;
    04) token="TO_LOWER_OK" ;;
    05) token="ROT13_OK" ;;
    06) token="GREP_RECURSIVE_OK" ;;
    07) token="REDIRECT_ONLY_OK" ;;
    08) token="PIPE_ONLY_OK" ;;
    09) token="PIPE_AND_REDIRECT_OK" ;;
    10) token="SIGTERM_UNLOCKED" ;;
    11) token="SORT_TOP_OK" ;;
    12) token="MD5_CHAIN_OK" ;;  # 特例扱い
    13) token="DIR_EXECUTE_BIT_OK" ;;
    14) token="GREP_CASE_WORD_OK" ;;
    15) token="FIND_EXEC_CLEAN_OK" ;;
    16) token="UNIQ_BASIC_OK" ;;
    17) token="CUT_SORT_UNIQ_OK" ;;
    18) token="TAIL_FOLLOW_OK" ;;
    19) token="INVISIBLE_CHARS_OK" ;;
    20) token="GIT_PRACTICE_OK" ;;
  esac

  if [[ "$idx" == "01" || "$idx" == "02" ]]; then
    echo "FLAG{${token}:${SESSION}}"
  elif [[ "$idx" == "12" ]]; then
    # ステージ12はローカルで計算した md5 が正解
    local ans="$ROOT/12_md5_chain/answer.md5"
    if [[ -f "$ans" ]]; then
      local h
      h="$(head -n1 "$ans" | tr -d '\r\n[:space:]')"
      echo "FLAG{${h}}"
    else
      echo "__MISSING__"
    fi
  else
    local h
    h="$(py_md5 "${token}:${SESSION}")"
    echo "FLAG{${h}}"
  fi
}

total=20
pass=0
printf "== 採点 (session: %s) ==\n" "$SESSION"
for i in $(seq -w 1 $total); do
  sub="$SESSION_DIR/$i.txt"
  expected="$(expect_flag "$i")"
  if [[ "$expected" == "__MISSING__" ]]; then
    echo "[$i] ✖ ステージの期待値ファイル未生成（初期化不備?）"
    continue
  fi
  if [[ -f "$sub" ]]; then
    got="$(head -n1 "$sub" | tr -d '\r\n')"
    if [[ "$got" == "$expected" ]]; then
      echo "[$i] ✅ OK"
      ((pass++))
    else
      echo "[$i] ❌ NG"
      echo "    提出:   $got"
      echo "    期待値: $expected"
    fi
  else
    echo "[$i] … 未提出"
  fi
done
echo "------------------------------"
echo "進捗: $pass / $total"
[[ $pass -eq $total ]] && echo "🎉 All clear!"
EOF
chmod +x "$ROOT/grade.sh"

# ------------------------------
# STAGES
# ------------------------------

# 01: ls -a（平文）
d=$(make_stage 1 "ls_hidden")
write_file "$d/.secret_flag" "$(flag_plain HIDDEN_LISTING_OK)"
write_md "$d/README.md" <<EOF
# ステージ01: 隠しファイルを見つけよう（ls -a）
**状況**: このフォルダに隠しファイルがあります（名前が\`.\`で始まる）。  
**クリア条件**: 隠しファイル内にあるフラグ（\`FLAG{...}\`）を見つけ、\`../session/01.txt\` に保存。  
**ヒント**:
- 隠しも含めて一覧: \`ls -a\`
- 中身を見る: \`cat .secret_flag\`

**例**:
\`\`\`bash
ls -a
cat .secret_flag
echo '$(flag_plain HIDDEN_LISTING_OK)' > ../session/01.txt
\`\`\`
EOF

# 02: less/head 簡単版（平文）
NEWLINES=$(for i in {1..100}; do echo; done)
d=$(make_stage 2 "less_head_easy")
write_md "$d/easy.txt" <<EOF
すぐ見える位置にフラグがあります。
$(flag_plain LESS_OR_HEAD_EASY_OK)
${NEWLINES}
EOF
write_md "$d/README.md" <<'EOF'
# ステージ02: less/headでファイル閲覧（やさしい）
**状況**: テキストファイルの冒頭近くにフラグがあります。  
**クリア条件**: `easy.txt` のフラグを読み、`../session/02.txt` に保存。  
**ヒント**:
- 一覧: `ls`
- 先頭だけ見る: `head easy.txt`
- ページャで見る: `less easy.txt`（終了は **q**）

**例**:
```bash
head easy.txt
less easy.txt
# 見つけたら保存
# echo 'FLAG{...}' > ../session/02.txt
```
EOF

# 03: chmod 実行 + ハッシュ出力（以後ハッシュ）
d=$(make_stage 3 "chmod_exec")
H03="$(flag_hashed EXEC_BIT_SET)"
write_md "$d/script.sh" <<'SH'
#!/usr/bin/env bash
# 実行ビットがないと動かないスクリプト。実行時にフラグ（md5ハッシュ）を表示します。
# 注意: 下の文字列は「囮」であり正解ではありません。cat/grep対策用です。
# FLAG{EXEC_BIT_SET}

# --- 実行ビット & 直接実行チェック（bash script.sh では失敗させる） ---
# ./script.sh のように実行されたときだけ BASH_SOURCE[0] == $0 になる
if [ "$0" != "${BASH_SOURCE[0]}" ] || [ ! -x "${BASH_SOURCE[0]}" ]; then
  echo "このスクリプトは実行ビットを付けて直接実行してください（例: chmod +x ./script.sh && ./script.sh）" >&2
  exit 1
fi

# 囮の平文（見えてしまうが不正解）
PLAINTEXT="FLAG{EXEC_BIT_SET}"

# 実行時に MD5 を計算して正解（ハッシュ値）を出力
# Linux 前提で md5sum を使用（先頭フィールドだけ出力）
printf '%s' "$PLAINTEXT" | md5sum | awk '{print $1}'
SH
# 埋め込み（置換）
sed -i.bak "s/__PLACEHOLDER__/${H03//\//\\/}/" "$d/script.sh" && rm "$d/script.sh.bak"
chmod 0644 "$d/script.sh"
write_md "$d/README.md" <<EOF
# ステージ03: 実行ビット（chmod u+x）
**状況**: このフォルダの \`script.sh\` は実行権限がありません。  
**クリア条件**: 実行可能にしてスクリプトを実行し、出力された **\`$H03\`** を \`../session/03.txt\` に保存。  
**ヒント**:
- 権限を付与: \`chmod u+x script.sh\`
- 実行: \`./script.sh\`
- 付与前に中身を見てもフラグのハッシュは分かっても、**採点は完全一致**です。

**例**:
\`\`\`bash
ls -l
chmod u+x script.sh
./script.sh
echo '$H03' > ../session/03.txt
\`\`\`
EOF

# 04: tr（大文字→小文字）誘導 → 別ファイルにフラグ（ハッシュ）
d=$(make_stage 4 "tr_tolower")
H04="$(flag_hashed TO_LOWER_OK)"
write_md "$d/noisy.txt" <<'EOF'
ThIs FiLe CoNtAiNs A HiNt:
LOCATE A LINE THAT SAYS: open FLAG.txt
EOF
write_file "$d/FLAG.txt" "$H04"
write_md "$d/README.md" <<'EOF'
# ステージ04: tr で小文字変換
**状況**: `noisy.txt` は大文字小文字が混在して読みにくい。  
**クリア条件**: `noisy.txt` を **小文字に変換**して手がかりを読み取り、指示どおり `FLAG.txt` を開いてフラグを取得し `../session/04.txt` に保存。  
**ヒント**:
- 標準入力→標準出力で変換: `cat noisy.txt | tr '[:upper:]' '[:lower:]'`
- 変換結果を `less` で読む: `cat noisy.txt | tr '[:upper:]' '[:lower:]' | less`

**例**:
```bash
cat noisy.txt | tr '[:upper:]' '[:lower:]'
cat FLAG.txt
# echo 'FLAG{...}' > ../session/04.txt
```
EOF

# 05: tr ROT13（解説つき）
d=$(make_stage 5 "tr_rot13")
H05="$(flag_hashed ROT13_OK)"
# ROT13でエンコードしたメッセージを用意（表示は ROT13 で元に戻す課題）
CIPH="$(python3 - <<PY
import codecs,sys
msg='Find and decode with ROT13 to reveal: ${H05}'
print(codecs.encode(msg, 'rot_13'))
PY
)"
write_md "$d/cipher.txt" <<EOF
$CIPH
EOF
write_md "$d/README.md" <<'EOF'
# ステージ05: ROT13 を tr で復号
**状況**: `cipher.txt` は **ROT13** で符号化されています（A↔N, B↔O ...）。  
**クリア条件**: ROT13 を適用して平文化し、出てきたフラグを `../session/05.txt` に保存。  
**ヒント（ROT13の例）**:
- "HELLO" → ROT13 → "URYYB"
- "URYYB" → ROT13 → "HELLO"
**コマンド例**:
- 復号: `tr 'A-Za-z' 'N-ZA-Mn-za-m'`
- パイプ: `cat cipher.txt | tr 'A-Za-z' 'N-ZA-Mn-za-m' | less`

**例**:
```bash
cat cipher.txt | tr 'A-Za-z' 'N-ZA-Mn-za-m'
# echo 'FLAG{...}' > ../session/05.txt
```
EOF

# 06: grep 再帰（解説充実、[]問題に触れる）
d=$(make_stage 6 "grep_recursive")
H06="$(flag_hashed GREP_RECURSIVE_OK)"
mkdir -p "$d/a/b/c"
write_file "$d/a/b/c/target[1].txt" "Note: use grep recursively.\n$H06\n"
write_md "$d/README.md" <<'EOF'
# ステージ06: grep -R（再帰検索）と固定文字列
**状況**: ディレクトリが深くネストしています。手作業で開くのは非効率。  
**クリア条件**: `grep` の再帰検索で **フラグが書かれた行** を見つけ、`../session/06.txt` に保存。  
**ヒント**:
- 再帰検索: `grep -R 'FLAG{' .`
- `[]` は**正規表現の文字クラス**なので、**リテラル**として扱うなら `-F` を使うか、`\[` `\]` とエスケープ。
- 行番号も見たい: `grep -R -n 'FLAG{' .`

**例**:
```bash
grep -R -n 'FLAG{' .
# 見つけたらコピペして保存
# echo 'FLAG{...}' > ../session/06.txt
```
EOF

# 07: リダイレクトだけ
d=$(make_stage 7 "redirect_only")
H07="$(flag_hashed REDIRECT_ONLY_OK)"
write_md "$d/emit_stderr.py" <<'PY'
import sys,os
from pathlib import Path
root = Path(__file__).resolve().parent.parent
sess = (root / ".session").read_text().strip()
import hashlib
token = "REDIRECT_ONLY_OK:"+sess
h = hashlib.md5(token.encode()).hexdigest()
# 標準エラーにだけ出力
print(f"FLAG{{{h}}}", file=sys.stderr)
print("Hint: 標準エラーをファイルに落とそう (2> errors.log)")
PY
write_md "$d/README.md" <<'EOF'
# ステージ07: 標準エラーをファイルへ（リダイレクト）
**状況**: スクリプトはフラグを **標準エラー(stderr)** にだけ出力します。  
**クリア条件**: エラー出力をファイルへリダイレクトしてフラグを取り出し、`../session/07.txt` に保存。  
**ヒント**:
- エラー出力のみファイルへ: `python3 emit_stderr.py 2> errors.log`
- 内容確認: `cat errors.log`

**例**:
```bash
python3 emit_stderr.py 2> errors.log
cat errors.log
# echo 'FLAG{...}' > ../session/07.txt
```
EOF

# 08: パイプだけ
d=$(make_stage 8 "pipe_only")
H08="$(flag_hashed PIPE_ONLY_OK)"
write_md "$d/mixed.log" <<EOF
noise: start
result: $H08
info: done
EOF
write_md "$d/README.md" <<'EOF'
# ステージ08: パイプで抽出（grep）
**状況**: ログにフラグ行が混ざっています。  
**クリア条件**: パイプで `grep` し、`result:` の行だけを取り出してフラグを `../session/08.txt` に保存。  
**ヒント**:
- パイプでつなぐ: `cat mixed.log | grep '^result:'`
- 2段: `cat mixed.log | grep '^result:' | cut -d' ' -f2`

**例**:
```bash
cat mixed.log | grep '^result:' | cut -d' ' -f2
# echo 'FLAG{...}' > ../session/08.txt
```
EOF

# 09: リダイレクト + パイプの組み合わせ
d=$(make_stage 9 "pipe_and_redirect")
H09="$(flag_hashed PIPE_AND_REDIRECT_OK)"
write_md "$d/dual.py" <<'PY'
import sys,os,hashlib
from pathlib import Path
root = Path(__file__).resolve().parent.parent
sess = (root / ".session").read_text().strip()
h = hashlib.md5(("PIPE_AND_REDIRECT_OK:"+sess).encode()).hexdigest()
print("stdout: noise line 1")
print("stderr: useful FLAG follows", file=sys.stderr)
print(f"FLAG{{{h}}}", file=sys.stderr)
print("stdout: noise line 2")
PY
write_md "$d/README.md" <<'EOF'
# ステージ09: パイプ + リダイレクト
**状況**: 役立つ情報は stderr に、ノイズは stdout に出ます。  
**クリア条件**: stderr をファイルやパイプで取り出し、フラグを `../session/09.txt` に保存。  
**ヒント**:
- stderrをファイルへ: `python3 dual.py 2> err.log`
- stderrだけを表示: `python3 dual.py 1>/dev/null`
- パイプに流す: `python3 dual.py 2>&1 | grep 'FLAG{'`

**例**:
```bash
python3 dual.py 2>&1 | grep 'FLAG{'
# echo 'FLAG{...}' > ../session/09.txt
```
EOF

# 10: ps/kill（TERM解説つき、実行しないと出ない）
d=$(make_stage 10 "ps_kill")
write_md "$d/sleepy.py" <<'PY'
import signal, sys, time, os, hashlib
from pathlib import Path
root = Path(__file__).resolve().parent.parent
sess = (root / ".session").read_text().strip()
token = "SIGTERM_UNLOCKED:"+sess
h = hashlib.md5(token.encode()).hexdigest()

def handler(signum, frame):
    print(f"FLAG{{{h}}}")
    sys.exit(0)

signal.signal(signal.SIGTERM, handler)
print(f"started pid={os.getpid()}; send SIGTERM to reveal the flag")
time.sleep(9999)
PY
write_md "$d/README.md" <<'EOF'
# ステージ10: ps と kill（SIGTERM）
**状況**: スクリプトは起動したまま待機し、**SIGTERM**（終了要求）を受けるとフラグを表示します。  
**クリア条件**: プロセスID(PID)を特定し、`kill -TERM <PID>` を送ってフラグを表示。`../session/10.txt` に保存。  
**ヒント**:
- 起動: `python3 sleepy.py &`
- PIDを探す: `ps aux | grep sleepy` / `pgrep -f sleepy.py`
- **SIGTERM**は「終了してね」の合図。`kill -TERM <PID>`（`kill`のデフォルトはSIGTERM）
- 終了したら前景に戻す: `fg`（必要なら）

**例**:
```bash
python3 sleepy.py &
pgrep -f sleepy.py
kill -TERM <PID>
# 表示されたFLAGを保存
# echo 'FLAG{...}' > ../session/10.txt
```
EOF

# 11: sort -t -k（厳密一致）
d=$(make_stage 11 "sort_keys")
H11="$(flag_hashed SORT_TOP_OK)"
write_md "$d/scores.csv" <<'CSV'
name,team,score
a,red,9
b,blue,12
c,red,15
d,blue,7
e,green,22
CSV
write_file "$d/FLAG.txt" "$H11"
write_md "$d/README.md" <<'EOF'
# ステージ11: sort のキー指定
**状況**: スコア付きのCSVがあります。  
**クリア条件**: 3列目（score）で **数値降順** に並べ、**最上位の行**を確認。フラグは `FLAG.txt` に用意済みなので、完全一致で `../session/11.txt` に保存。  
**ヒント**:
- 区切り文字指定: `-t,`
- キー範囲: `-k3,3`（3列のみ）
- 数値降順: `-n` と `-r` を併用（`-nr`）
- 例: `sort -t, -k3,3nr scores.csv | head -1`

**例**:
```bash
sort -t, -k3,3nr scores.csv | head -1
cat FLAG.txt
# echo 'FLAG{...}' > ../session/11.txt
```
EOF

# 12: md5 連結（tr/sed案内）—特例：正解は answer.md5 に入っており、FLAG{<その値>} を提出
d=$(make_stage 12 "md5_chain")
# 3語を連結（改行なし）の md5 を教材が計算して用意
write_md "$d/keywords.txt" <<'TXT'
ALPHA
BETA
GAMMA
TXT
python3 - <<'PY' >"$d/answer.md5"
import hashlib,sys
kw = "ALPHABETAGAMMA"
print(hashlib.md5(kw.encode()).hexdigest())
PY
write_md "$d/README.md" <<'EOF'
# ステージ12: 改行を消してMD5（tr/sed）
**状況**: 3行のキーワードを**改行なしで連結**した md5 を計算します。  
**クリア条件**: `keywords.txt` を結合（**改行削除**）→ md5 を求め、`answer.md5` と一致することを確認。**提出は** `FLAG{<answer.md5の値>}` を `../session/12.txt` に保存。  
**ヒント**:
- 改行削除: `tr -d '\n' < keywords.txt`
- 連結→md5（Linux例）: `tr -d '\n' < keywords.txt | md5sum | cut -d' ' -f1`
- macOS例: `tr -d '\n' < keywords.txt | md5`

**例**:
```bash
tr -d '\n' < keywords.txt | md5sum | cut -d' ' -f1   # Linux
# echo 'FLAG{<そのハッシュ>}' > ../session/12.txt
```
EOF

# 13: ディレクトリの実行(x)ビット
d=$(make_stage 13 "chmod_dirx")
H13="$(flag_hashed DIR_EXECUTE_BIT_OK)"
mkdir -p "$d/vault"
write_file "$d/vault/flag" "$H13"
chmod 0400 "$d/vault"
write_md "$d/README.md" <<'EOF'
# ステージ13: ディレクトリの実行(x)ビット
**状況**: `vault/` は **読み取り(r)** だけ付いています。ディレクトリに入るには **実行(x)** が必要です。  
**クリア条件**: `vault` に実行権を付けて中の `flag` を読み、`../session/13.txt` に保存。  
**ヒント**:
- 権限の意味: ディレクトリの `x` は「中に**入れる**」権限。
- エラーの違いを体験: `ls vault` はできても、`cat vault/flag` は `x` がないと失敗。
- 付与: `chmod +x vault`

**例**:
```bash
ls -ld vault
chmod +x vault
cat vault/flag
# echo 'FLAG{...}' > ../session/13.txt
```
EOF

# 14: grep 大文字小文字/単語境界（明確化）
d=$(make_stage 14 "grep_case_word")
H14="$(flag_hashed GREP_CASE_WORD_OK)"
write_md "$d/mix.txt" <<'TXT'
flag{nope}
FLAG{CASE_SENSITIVE_FAKE}
XFLAG{nope}
FLAG{REAL_MATCH_FAKE}
TXT
write_file "$d/FLAG.txt" "$H14"
write_md "$d/README.md" <<'EOF'
# ステージ14: 大文字小文字 / 単語境界
**状況**: 似た行が紛れています。正しいフラグは別ファイル `FLAG.txt` にあります。  
**クリア条件**: 誤検出を避けるオプションを確認しつつ、正しいフラグを `FLAG.txt` から読み、`../session/14.txt` に保存。  
**ヒント**:
- 大文字小文字を無視: `-i`
- 単語全体一致: `--word-regexp`（今回は学習用に存在確認だけ）
- ファイル指定で確実に読む: `cat FLAG.txt`

**例**:
```bash
grep -n 'FLAG{' mix.txt
cat FLAG.txt
# echo 'FLAG{...}' > ../session/14.txt
```
EOF

# 15: find + exec（バグ修正版）
d=$(make_stage 15 "find_exec")
H15="$(flag_hashed FIND_EXEC_CLEAN_OK)"
mkdir -p "$d/tree/a" "$d/tree/b"
write_file "$d/tree/a/x.tmp" "tmp"
write_file "$d/tree/hidden.flag" "$H15"
write_md "$d/reveal.sh" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
# *.tmp が一つも無いときだけ flag を出す
if find tree -name '*.tmp' -print -quit | grep -q . ; then
  echo "まだ *.tmp が残っています。先に掃除してください。"
  exit 1
fi
mv -f tree/hidden.flag ./flag.txt
echo "Revealed: flag.txt"
SH
chmod +x "$d/reveal.sh"
write_md "$d/README.md" <<'EOF'
# ステージ15: find で掃除してから reveal
**状況**: `tree/` 以下に `*.tmp` が残っている間は `reveal.sh` がフラグを出しません。  
**クリア条件**: `*.tmp` を削除してから `./reveal.sh` を実行し、出てきた `flag.txt` のフラグを `../session/15.txt` に保存。  
**ヒント**:
- 削除: `find tree -name '*.tmp' -delete`
- 動作確認: `find tree -name '*.tmp'`
- 実行: `./reveal.sh`

**例**:
```bash
find tree -name '*.tmp'
find tree -name '*.tmp' -delete
./reveal.sh
cat flag.txt
# echo 'FLAG{...}' > ../session/15.txt
```
EOF

# 16: uniq（基本）
d=$(make_stage 16 "uniq_basic")
H16="$(flag_hashed UNIQ_BASIC_OK)"
write_md "$d/values.txt" <<'TXT'
apple
orange
apple
banana
apple
TXT
write_file "$d/FLAG.txt" "$H16"
write_md "$d/README.md" <<'EOF'
# ステージ16: uniq（基本）
**状況**: 重複のあるリスト。  
**クリア条件**: 最頻ワードを調べ、学習として `FLAG.txt` を開いてフラグを提出（完全一致）。  
**ヒント**:
- `uniq` は**連続行**しかまとめない → まず `sort` が必要
- 頻度: `sort values.txt | uniq -c | sort -rn | head -1`

**例**:
```bash
sort values.txt | uniq -c | sort -rn | head -1
cat FLAG.txt
# echo 'FLAG{...}' > ../session/16.txt
```
EOF

# 17: cut/sort/uniq（応用）
d=$(make_stage 17 "cut_sort_uniq")
H17="$(flag_hashed CUT_SORT_UNIQ_OK)"
write_md "$d/events.csv" <<'CSV'
ts,kind
1,info
2,warn
3,info
4,info
5,error
6,info
CSV
write_file "$d/FLAG.txt" "$H17"
write_md "$d/README.md" <<'EOF'
# ステージ17: cut + sort + uniq（応用）
**状況**: CSVの2列目(kind)の最頻値を調べます。  
**クリア条件**: パイプで集計し、`FLAG.txt` のフラグを提出。  
**ヒント**:
- 2列目だけ: `cut -d, -f2 events.csv`
- 集計: `cut ... | sort | uniq -c | sort -rn | head -1`

**例**:
```bash
cut -d, -f2 events.csv | tail -n +2 | sort | uniq -c | sort -rn | head -1
cat FLAG.txt
# echo 'FLAG{...}' > ../session/17.txt
```
EOF

# 18: tail -f とバックグラウンド（&）
d=$(make_stage 18 "tail_watch")
H18="$(flag_hashed TAIL_FOLLOW_OK)"
write_md "$d/producer.sh" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
sleep 1
echo "work..." >> stream.log
sleep 2
# フラグの行
echo "__FLAG_PLACEHOLDER__" >> stream.log
SH
sed -i.bak "s/__FLAG_PLACEHOLDER__/${H18//\//\\/}/" "$d/producer.sh" && rm "$d/producer.sh.bak"
chmod +x "$d/producer.sh"
: > "$d/stream.log"
write_md "$d/README.md" <<'EOF'
# ステージ18: tail -f とバックグラウンド
**状況**: スクリプトが時間差でログにフラグを書き込みます。  
**クリア条件**: `./producer.sh &` でバックグラウンド起動し、`tail -f stream.log` でフラグ行を確認して提出。  
**ヒント**:
- バックグラウンド起動: `./producer.sh &`
- 追尾表示: `tail -f stream.log`（終了は `Ctrl+C`）

**例**:
```bash
./producer.sh &
tail -f stream.log
# echo 'FLAG{...}' > ../session/18.txt
```
EOF

# 19: 制御文字の可視化（目的を明確に）
d=$(make_stage 19 "invisible_chars")
H19="$(flag_hashed INVISIBLE_CHARS_OK)"
printf "BEGIN\033[0m END\n$H19\n" > "$d/colored.txt"
write_md "$d/README.md" <<'EOF'
# ステージ19: 制御文字を見破る
**状況**: ファイルには制御文字が混ざっており、見づらい。  
**クリア条件**: 制御文字を可視化して**正確なフラグ**を読み取り、`../session/19.txt` に保存。  
**ヒント**:
- 制御文字を可視化: `cat -v colored.txt` / `od -c colored.txt | less`
- 目的は **フラグの厳密な文字列** をコピペすること

**例**:
```bash
cat -v colored.txt
# echo 'FLAG{...}' > ../session/19.txt
```
EOF

# 20: Git（最後に配置、段階学習）
d=$(make_stage 20 "git_basics")
pushd "$d" >/dev/null
git init -q
echo "first note" > note.txt ; git add . ; git commit -q -m "init"
# tag 側のFLAG
H20="$(flag_hashed GIT_PRACTICE_OK)"
echo "$H20" > tagflag.txt ; git add tagflag.txt ; git commit -q -m "add tag flag"
git tag v1.2.3
# branch 側の練習（FLAGは tag に置いたので、branchは学習用）
git checkout -q -b practice
echo "practice branch" > branch.txt ; git add . ; git commit -q -m "practice branch"
git checkout -q main
popd >/dev/null
write_md "$d/README.md" <<'EOF'
# ステージ20: Git 基本（log → branch → tag）
**状況**: まずは `git` の基本操作を段階的に体験します。  
**クリア条件**: 最後に **タグ `v1.2.3` の中身**からフラグを取得し、`../session/20.txt` に保存。

## 手順
### 1) ログを見る
```bash
git log --oneline --decorate --graph
```

### 2) ブランチの切り替え練習
```bash
git branch
git switch practice       # or: git checkout practice
cat branch.txt            # 確認
git switch main
```

### 3) タグからファイルを見る（ここがフラグ）
```bash
git tag -l
git show v1.2.3:tagflag.txt
# => FLAG{...} を確認して提出
```
EOF

# ------------------------------
# 初期採点（現在の提出状況を表示）
# ------------------------------
echo "Setup complete under: $ROOT"
echo
( cd "$ROOT" && ./grade.sh )
