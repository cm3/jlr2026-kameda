# Quarto talk sample

このサンプルは、`talk.qmd` を正本として、

- `revealjs` (HTML スライド)
- `pptx` (PowerPoint)

の両方を出力する最小構成です。

詳しい運用メモ:

- `../docs/quarto-workflow.md`
- `../docs/ndlocr-lite.md`

## 1. Quarto のインストール

### macOS (Homebrew)

```bash
brew install --cask quarto
quarto check
```

### macOS / Windows / Linux (公式インストーラ)

公式の Download ページから OS に合ったインストーラを入れてください。
インストール後に確認:

```bash
quarto check
```

### VS Code 拡張 (任意)

VS Code を使うなら Quarto 拡張を入れると便利です。

## 2. このサンプルを開く

```bash
cd quarto-files
```

## 3. プレビュー

執筆中はまずこれ:

```bash
quarto preview talk.qmd
```

保存のたびに再レンダされ、ブラウザが更新されます。

## 4. HTML (revealjs) を出力

```bash
quarto render talk.qmd --to revealjs
```

生成物:

- `talk.html`

## 5. PowerPoint を出力

```bash
quarto render talk.qmd --to pptx
```

生成物:

- `talk.pptx`

## 6. YAML に書いた全 format を一度に出力

```bash
quarto render talk.qmd
```

`talk.qmd` の YAML で `revealjs` と `pptx` を指定しているので、両方まとめて出力されます。

## 7. よく使う構文

### スライドごとのタグ

```markdown
## 問題設定 {.main .paper-seed .general}
```

### スライド内の余談

```markdown
::: {.aside .digression}
ここに余談を書く
:::
```

### 発表者ノート

```markdown
::: {.notes}
ここに発表者用メモを書く
:::
```

## 8. 運用メモ

- タグは class として扱う
- 役割タグは 1 枚につき 1 個を基本にする
- `paper-seed` や `expand` は論文化時の回収目印に使う
- HTML 側の見た目調整は `styles.css` で行う
- PPTX 側の直前修正は派生物として割り切る
