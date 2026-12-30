---
title: 純粋関数
tags: [programming]
---

同じ引数なら同じ結果を返し、副作用もない関数。純関数ともいう。

```js
const total = (price, quantity) => price * quantity;
```

計算結果が同じでも、毎回ログを書き出すと副作用がある。

関連：[関数型プログラミング](0w0j.md)
