---
title: Bash の read -s
tags: [bash]
---

`read -s` は端末から入力を読むときに文字の表示を止める。パスワードに空白やバックスラッシュを使えるように、[`IFS= read -r`](7ce1.md)と組み合わせる。

```bash
IFS= read -r -s -p 'Password: ' password
printf '\n'
```
