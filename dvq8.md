---
title: Linux のディレクトリ構成の基本
tags: [linux]
---

起点は `/`。別のディスクもここからたどれる。

- `/home` は一般ユーザーのホーム、`/root` は root のホーム
- `/etc` は設定、`/usr/bin` はコマンド
- `/var/lib` はアプリのデータ、`/var/log` はログ
- `/tmp` は一時ファイル、`/run` は起動中だけ使うデータ
- `/dev` はデバイスファイル、`/proc` や `/sys` はプロセスや機器の情報
- `/boot` は起動に使うファイル

[Filesystem Hierarchy Standard 3.0](https://refspecs.linuxfoundation.org/FHS_3.0/fhs/index.html)
