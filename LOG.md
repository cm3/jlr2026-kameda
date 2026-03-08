# LOG

## 2026-03-08

- `quarto-talk-sample` を `quarto-files` にリネームし、参照先も最低限更新した。
- `ndlocr-lite` をこの workspace で使えるように整備した。
- 導入方針は、デフォルトの `python3` を使い、依存は `tools/ndlocr-lite-site` へ `pip --target` で入れる形を優先した。
- 補助スクリプトとして `scripts/install-ndlocr-lite.sh` と `scripts/ndlocr-lite` を追加した。
- `scripts/ndlocr-lite` は `webp` 入力を自動で `png` に変換してから `ndlocr-lite` に渡すようにした。
- 導入メモを `docs/ndlocr-lite.md` に記録した。
- `ref/nihonshi-kenkyu-2026-02/IMG_2105.webp` と `IMG_2106.webp` に対して OCR を実行し、結果を `tools/ndlocr-output/` に出力した。
- OCR 結果をもとに、記事「日本史研究会会員のみなさんへ -会財政の現状について-」のみを抽出して `ref/nihonshi-kenkyu-2026-02/nihonshi-kenkyu-kaizaisei-message.md` を作成した。
