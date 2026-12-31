---
title: ヒアドキュメント（heredoc）
tags: [bash]
---

ヒアドキュメント（heredoc）は複数行のテキストをコマンドの標準入力に渡す[リダイレクト](9xqd.md)の一種。

```bash
name=Alice
cat <<EOF
Hello, $name
EOF
cat <<'EOF'
Hello, $name
EOF
```

最初の `cat` は `Hello, Alice` を出力する。次の例では開始側の区切り語を引用したので、Bash は変数展開やコマンド置換をせず、`Hello, $name` をそのまま渡す。

終了行には `EOF` だけを書く。前後に空白があると Bash は終了行と見なさない。

[Bash の Here Documents](https://www.gnu.org/software/bash/manual/html_node/Redirections.html#Here-Documents)
