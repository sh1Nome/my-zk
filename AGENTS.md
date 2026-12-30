---
title: エージェントの作業ルール
tags: [etc]
---

## ノートの操作

このリポジトリでは [zk](https://github.com/zk-org/zk) でノートを管理する。
Docker Sandboxes 内でも `zk` コマンドを使える。

- ノートを検索するときは `zk list` を使うこと
- ノートを作成するときは `zk new --no-input --print-path --title "タイトル"` を使うこと
- ノートを書くときは [README.md](README.md) の記述規則に従うこと
- ノートを作成・更新したときは `yomiyasu` で本文を推敲すること

## コミット

`main` ブランチではコミットに署名が必要なため、依頼者がホスト側でコミットする。

- Docker Sandboxes 内ではステージング、コミット、プッシュをしないこと
- 変更後は動作を検証し、変更内容を依頼者に報告すること
