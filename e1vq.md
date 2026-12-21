---
title: sbx が PC のストレージを圧迫してるときにやること
tags: [sbx, ai]
---

```
sbx df --verbose
sbx template prune --all --dry-run
sbx template prune --all
```
