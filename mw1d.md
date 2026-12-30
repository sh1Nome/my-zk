---
title: CSP (Content Security Policy)
tags: [web, security]
---

ページがどこから何を読み込んでよいか、ブラウザーに伝える仕組み。XSS 対策の一つ。

```http
Content-Security-Policy: default-src 'self'; img-src 'self' https://images.example.com
```

この例ではスクリプトは同一オリジンから、画像は同一オリジンに加えて `images.example.com` からも読み込める。

関連：[CORS](ea9t.md)

[MDN – CSP](https://developer.mozilla.org/ja/docs/Web/HTTP/Guides/CSP)
