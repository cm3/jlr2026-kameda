# AGENTS.md

この workspace は `/Users/user/local/nlp2026.local/JLR2026`。

作業を始めるときは、まず以下を確認すること。

- `docs/quarto-workflow.md`
- `docs/ndlocr-lite.md`
- `LOG.md`

Quarto スライドの正本と関連ファイル:

- 本体: `quarto-files/talk.qmd`
- タグ仕様: `quarto-files/tags.yaml`
- スタイル: `quarto-files/styles/theme-tags.scss`

運用ルール:

- `talk.qmd` 先頭の `source_registry` コメントは維持する。
- `quarto-files/talk.sources.json` を編集した場合は、作業後に必ず `sstash fix quarto-files/talk.sources.json` と `sstash validate quarto-files/talk.sources.json` を実行する。
- `used_in`、`local_path`、`file`、`target`、または `talk.qmd` との対応に関わる変更をした場合は、追加で `sstash validate --strict quarto-files/talk.sources.json` も実行する。
- `talk.sources.json` の変更は validator が通る状態で終える。
- Quarto の生成物や OCR 用のローカル依存は commit 対象外。
- `tags.yaml` は再生成ルールと意味論に寄せ、一回限りの見た目調整はまず `theme-tags.scss` で行う。
