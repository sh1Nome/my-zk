---
title: HTTP/1.1 と HTTP/2 の違い
tags: [web]
---

同じ接続で画像と CSS をこの順にリクエストしたときの違い。

- HTTP/1.1 は要求順に応答するので、画像を送り終えてから CSS を送る
- HTTP/2 はデータを小分けにして送るので、画像の途中で CSS も送れる

[RFC 9112](https://www.rfc-editor.org/rfc/rfc9112) / [RFC 9113](https://www.rfc-editor.org/rfc/rfc9113)
