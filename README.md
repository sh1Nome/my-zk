---
title: sh1Nome/my-zk について
tags: [etc]
---

[zk-org/zk](https://github.com/zk-org/zk) を使った私専用のノート。  
互換性のために、YAML フロントマターには `title` と `tags` のみを使っている。  
title 属性を使うため md の見出しレベル 1 は書かない。  
この設計により、他のツールへの移行がスムーズになる。

## Docker Sandboxes での起動

リポジトリのルートで `sbx env run` を実行する。  
`sbxenv.yaml` が指定する `kits/zk` からサンドボックスに zk をインストールする。
