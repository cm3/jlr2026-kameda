# Quarto Slide Workflow

このリポジトリで Quarto スライドを修正するときの運用メモ。
都度会話で思い出さなくてよい前提をここに寄せる。

## ファイルの役割

- `quarto-files/talk.qmd`
  発表スライドの正本。
- `quarto-files/talk.sources.json`
  スライドごとの出典・画像 provenance・引用候補メモの sidecar。
- `quarto-files/refs.bib`
  論文・スライドで正式に使う citation DB。
- `quarto-files/styles/theme-tags.scss`
  revealjs 向けの見た目。
- `quarto-files/tags.yaml`
  タグ語彙と SCSS 再生成用の仕様。
- `docs/ndlocr-lite.md`
  OCR 導入と実行方法。
- `ref/`
  手元参照用の原資料。

## 基本方針

- まず `talk.qmd` を編集する。
- 見た目の微調整は最初は `theme-tags.scss` を直接直してよい。
- 再生成しても残したいルールだけを、後から `tags.yaml` に戻す。
- `tags.yaml` は意味論と再生成ルールに寄せ、個別の一回限りの見た目調整は入れすぎない。

## `tags.yaml` の扱い

`tags.yaml` は「そのまま CSS」ではなく、SCSS を再生成するための仕様。

実務上は次の順で扱う。

1. まず `theme-tags.scss` を直接直す。
2. 良かった修正が繰り返し必要そうなら `tags.yaml` に還元する。
3. `tags.yaml` には以下を優先して残す。

- クラスの意味
- revealjs を壊さない制約
- 再生成で毎回必要な構造
- タイトルスライドや block tag のような非自明な扱い

逆に、以下は `tags.yaml` に入れすぎない。

- 一回限りの見た目の微調整
- 現在の発表だけにしか効かない数値合わせ
- `llm_instruction` と重複する補助メタデータ

## `source_registry` コメント

`talk.qmd` 先頭の HTML comment は、公開 HTML には出さずにソース側だけで参照元を残すための場所。
現在は詳細本体を `talk.sources.json` に寄せ、コメント側はそのポインタを置く。

現状の運用:

- `revealjs.strip-comments: true` なので、コメントは公開 HTML に出ない。
- 実体の registry は `talk.sources.json` に置き、コメント側は `registry_file` などの薄い案内だけを残す。
- 画像やローカル参照資料、OCR 出力、整形済み md への導線は `talk.sources.json` に書いてよい。

向いている情報:

- `talk.sources.json` の場所
- `refs.bib` の場所
- sidecar の schema version

向いていない情報:

- 長い説明文
- スライド本文そのもの
- 公開 repo に載せたくない強い内部情報

`qmd` 自体も公開する場合は、詳細情報は `talk.sources.json` ではなく別の非公開メモへ移す。

## sidecar と bibliography の分担

- `talk.sources.json`
  制作中メモ、画像 provenance、未確定の引用候補、`ref/` との対応
- `refs.bib`
  論文やスライドで正式に引用する文献
- `talk.qmd`
  `bibliography: refs.bib` を参照し、本文で `[@key]` を使う

## タイトルスライド

- タイトルスライドは `title-slide-attributes.class: title-main` で個別に扱う。
- 通常スライドの見出しレイアウトをタイトルスライドに当てない。
- 改行位置を固定したいときは `title` に `<br>` を使ってよい。
- ブラウザの `<title>` を別に保ちたい場合だけ `pagetitle` を併用する。

## 画像・ロゴの扱い

- 外部画像はまず `quarto-files/assets/images/` に保存する。
- 出典は `talk.sources.json` に残し、`source_registry` はその案内に使う。
- 文中のロゴ差し込みは、必要なら inline image + SCSS で調整する。
- 公開物では外部 URL 直参照よりローカル配置を優先する。

## OCR / 参照資料

- OCR は `./scripts/ndlocr-lite` を使う。
- `webp` は wrapper が自動で `png` に変換する。
- 出力は `tools/ndlocr-output/` に置く。
- 参照画像から手修正した md を作ったら、必要に応じて `source_registry` から辿れるようにする。

## レンダリング確認

通常はこれだけでよい。

```bash
quarto render quarto-files/talk.qmd --to revealjs
```

執筆中の確認:

```bash
cd quarto-files
quarto preview talk.qmd
```

確認ポイント:

- タイトルスライドの崩れ
- `aside` や badge が revealjs の表示を壊していないか
- 画像パスがローカル参照で通っているか
- `source_registry` を触っただけなら見た目に影響がないこと

## コミット方針

コミット対象:

- `talk.qmd`
- `theme-tags.scss`
- `tags.yaml`
- `docs/`
- `ref/` 内の必要な原資料や手修正 md
- helper scripts

通常 commit しないもの:

- `quarto-files/talk.html`
- `quarto-files/talk_files/`
- `.ocr/`
- `tools/ndlocr-*`
- OCR 出力キャッシュ

## 迷ったときの優先順位

1. `talk.qmd` の可読性を守る。
2. revealjs の表示を壊さない。
3. 再生成で必要な知識だけ `tags.yaml` に戻す。
4. 出典は `source_registry` で辿れるようにする。
