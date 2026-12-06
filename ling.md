---
title: winget について
tags: [windows, package]
---

Windows で使えるパッケージ管理ツール。

* `winget upgrade --id パッケージ名`: パッケージをアップデート
* `winget install --id パッケージ名`: パッケージをインストール
* `winget uninstall --id パッケージ名`: パッケージをアンインストール
* `winget list`: インストール済みパッケージを表示
* `winget list --upgrade-available`: アップデートできるパッケージ一覧を表示
* `winget pin add --id`: パッケージをピン留め
* `winget pin remove --id`: パッケージのピン留めを解除
* `winget pin reset`: パッケージのピン留めをリセット
* `winget pin list`: パッケージのピン留め一覧を表示
