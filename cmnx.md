---
title: sudoers の書き方
tags: [linux, security]
---

alice がパスワードなしで任意のコマンドを root として実行できるようにする例。

```sudoers
alice ALL=(ALL:ALL) NOPASSWD: ALL
```
