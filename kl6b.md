---
title: DNS レコード
tags: [infra]
---

ドメイン名にひもづく情報の単位。

```dns
www.example.com. IN A 192.0.2.10
```

この例だと `www.example.com` の IPv4 アドレスは `192.0.2.10`。

- A / AAAA は IPv4 / IPv6 アドレス
- CNAME は別名が指す正規名
- MX はメールの配送先
- TXT はドメインの所有確認などに使う文字列
- NS は権威 DNS サーバー名
- SOA (Start of Authority) はゾーンの管理情報

[RFC 1035 §3](https://www.rfc-editor.org/rfc/rfc1035#section-3)
