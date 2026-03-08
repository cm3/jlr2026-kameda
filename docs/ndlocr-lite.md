# NDLOCR-Lite

この workspace では、公式の `ndl-lab/ndlocr-lite` をローカル clone し、まず `python3.10.16` + workspace 配下 `--target` で使う。そこが失敗した場合だけ venv に fallback する。

## 公式情報

- Repository: <https://github.com/ndl-lab/ndlocr-lite>
- CLI usage: repository README の `Command Line Interface (CLI)`

## 導入

```bash
./scripts/install-ndlocr-lite.sh
```

デフォルトでは以下に入る。

- Source: `tools/ndlocr-lite-src`
- Site packages: `tools/ndlocr-lite-site`
- Venv: `tools/ndlocr-lite-venv`
- OCR cache / converted inputs: `tools/ndlocr-output/.cache`

必要なら環境変数で変更できる。

```bash
NDLOCR_LITE_SRC=/path/to/src NDLOCR_LITE_SITE=/path/to/site NDLOCR_LITE_VENV=/path/to/venv ./scripts/install-ndlocr-lite.sh
```

既定では system python install を先に試し、失敗した場合のみ venv fallback する。fallback を禁止したい場合:

```bash
NDLOCR_LITE_ALLOW_VENV_FALLBACK=0 ./scripts/install-ndlocr-lite.sh
```

## 実行

ラッパー経由で呼ぶ。

```bash
./scripts/ndlocr-lite --help
```

単一画像:

```bash
./scripts/ndlocr-lite \
  --sourceimg ref/nihonshi-kenkyu-2026-02/IMG_2105.webp \
  --output tools/ndlocr-output/2105
```

ディレクトリ単位:

```bash
./scripts/ndlocr-lite \
  --sourcedir ref/nihonshi-kenkyu-2026-02 \
  --output tools/ndlocr-output/nihonshi-kenkyu-2026-02
```

## Codex / Claude Code からの呼び方

どちらも shell command を実行できるので、専用連携は不要。以下のラッパーをそのまま呼べばよい。

```bash
./scripts/ndlocr-lite --sourceimg <input> --output <output>
```

この wrapper は source clone の `src/ocr.py` を、まず system python + `PYTHONPATH=tools/ndlocr-lite-site` で実行し、必要なら venv へ fallback する。
`webp` 入力は wrapper 側で `png` に自動変換してから `ndlocr-lite` に渡す。
