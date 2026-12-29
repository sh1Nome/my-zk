---
title: sbx rm 後に MCP サーバーの登録が残るとき
tags: [sbx]
---

## 発生条件

1. `sbx env run` を実行し、MCP Gateway 経由で MCP サーバーを起動する
2. `sbx rm` でサンドボックスを削除する
3. もう一度 `sbx env run` を実行する

## 環境を再作成するときのエラー

サンドボックスを削除しても MCP サーバーの登録と所有者情報が残り、環境の再作成に失敗する。

```text
error: MCP server "crit-ports" belongs to environment sandbox "codex-my-zk"; rename it in sbxenv.yaml or remove it through its owning environment
```

`sbx mcp list` には対象のサーバーが表示されるが、通常の `sbx mcp rm` では `not found` と表示され、登録を削除できない。

## 対処法

以下の手順は [Docker の公式ドキュメント](https://docs.docker.com/reference/cli/sbx/mcp/rm/) に基づく。実環境で問題が解消するかは未確認。

`--sandbox` には、MCP サーバーを所有していた削除済みのサンドボックス名を指定する。次の例では `codex-my-zk` の削除後に残った `crit-ports` と `tgrep` の登録を削除する。

```bash
sbx mcp rm --registration-only crit-ports --sandbox codex-my-zk
sbx mcp rm --registration-only tgrep --sandbox codex-my-zk
```

`sbx mcp list` で両方の登録が一覧から消えたことを確認してから、`sbx env run` で環境を再作成する。

```bash
sbx mcp list
sbx env run
```

## 注意点

- `sbx rm` で MCP サーバーの登録まで削除できるとは限らない
- `--registration-only` を指定すると、登録とともに所有者情報と承認情報も削除するが、保存済みの認証情報と実行中の MCP プロセスは保持する
- `sbxenv.yaml` に定義した MCP サーバーは次回の `sbx env run` で承認すると再登録できる
