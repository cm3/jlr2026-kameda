# LOG

## 2026-03-10

- `quarto-files/talk.sources.json` を `schema_version: 4` に上げ、target 固有の `license_notice` を `items` から `target.license_notice` へ移した。
- item record から運用上使っていない `status` を落とし、`quote` / `link` / `asset` の生成ロジックもそれに合わせて整理した。
- qhelper の command model を interactive-first に寄せ、`asset` / `download` / `quote` / `link` は missing field を prompt で補う形に揃えた。
- `quote` は URL あり/なしの両方を受けるようにし、旧 `add-quote` 相当の manual capture を統合した。
- viewer は schema v4 に追従し、`target.license_notice` を top panel から表示するようにした。

## 2026-03-09

- `tools/quarto-metadatahelper/qmeta.py` の肥大化を解消するため、`qmeta_lib/` 以下へ `registry` / `records` / `license` / `bibtex` / `interactive` / `commands` / `main` に責務分割した。
- `qmeta.py` 自体は薄い launcher にし、既存の起動形は維持した。
- 対話入力の日本語 IME 問題に対して、自前の terminal line editor を育てる方針はやめ、最小依存として `prompt_toolkit` を採用する方針に切り替えた。
- `prompt_toolkit` が必要なのは対話入力部分だけで、非対話の処理本体は引き続き標準ライブラリ中心で保つ方針に整理した。
- `tools/quarto-metadatahelper/requirements.txt` を追加し、最小依存を明示した。
- `help.md` と `quarto_note.md` の方針説明を、zero-dependency 前提から現在の実装方針に合わせて更新した。
- `qmeta.py quote` に Wayback 保存/確認のフローを追加し、yes/no prompt または `--archive-web` で `source.web_archive` を記録できるようにした。
- `matsuura_goethe_0211` には、2026-03-09 時点で確認できた Wayback snapshot URL を記録した。
- `qmeta.py quote` では、Wayback とは別に `archive.md` などの手入力 archive URL を `source.web_archive` へ単純上書きできるように整理した。
- `researchmap_robot_txt` には手元で取得した `https://archive.md/x4kba` を `web_archive` として記録した。
- `qmeta.py show` は text summary だけでなく、registry JSON をローカル HTTP server 経由で読む HTML viewer を起動するようにした。旧 summary は `show --text` に残した。
- `qmeta.py quote` の既定 `kind` を `quote` に揃え、HTML 取得時は `source.title` もその場で保存するようにした。
- `qmeta.py link` は `final_url` を常時保存するのをやめ、元 URL と異なるときだけ `redirected_to` を持つようにした。
- viewer は `bibliography.imported_entries` を section として表示し、`web_archive` を「リンク + detail」で見せるようにした。
- asset record に `context` を持てるようにし、`add-asset` / `download` で掲載元ページ URL と title を薄い link metadata として記録できるようにした。
- registry schema を `schema_version: 3` に上げ、top-level `items` に集約した。各 record は `type` を持ち、旧 `assets` / `quotes` / `links` / `bibliography.imported_entries` / `rights` はフラットな item 群へ整理した。
- viewer は素の `index.html` 内 script から `lit` ベースへ移行し、表示ルールの主軸を `viewer/schema.yaml` へ外出しした。現時点の browser-side 編集は `note` のみ。
- viewer の整理を続け、CSS は `viewer/styles.css`、純粋 helper は `viewer/runtime.js` へ分離した。`app.js` は state と rendering に寄せた。

## 2026-03-08

- `quarto-talk-sample` を `quarto-files` にリネームし、参照先も最低限更新した。
- `ndlocr-lite` をこの workspace で使えるように整備した。
- 導入方針は、デフォルトの `python3` を使い、依存は `tools/ndlocr-lite-site` へ `pip --target` で入れる形を優先した。
- 補助スクリプトとして `scripts/install-ndlocr-lite.sh` と `scripts/ndlocr-lite` を追加した。
- `scripts/ndlocr-lite` は `webp` 入力を自動で `png` に変換してから `ndlocr-lite` に渡すようにした。
- 導入メモを `docs/ndlocr-lite.md` に記録した。
- `ref/nihonshi-kenkyu-2026-02/IMG_2105.webp` と `IMG_2106.webp` に対して OCR を実行し、結果を `tools/ndlocr-output/` に出力した。
- OCR 結果をもとに、記事「日本史研究会会員のみなさんへ -会財政の現状について-」のみを抽出して `ref/nihonshi-kenkyu-2026-02/nihonshi-kenkyu-kaizaisei-message.md` を作成した。
- Quarto/revealjs の再発防止メモ:
  `cut-first` で `.reveal .slides section` 全体に `opacity` をかけると revealjs の表示制御を壊す。
  編集状態はバッジ、ボーダー、見出し装飾など局所的な印で表現する。
- Quarto の provenance / quote memo を `quarto-files/talk.sources.json` に外出しし、`talk.qmd` 冒頭の `source_registry` はポインタへ整理した。
- `quarto-files/refs.bib` を追加し、Quarto の正式 citation 置き場を分離した。
- `tools/quarto-metadatahelper/` に zero-dependency の metadata helper CLI を追加した。
- `qmeta.py download <url>` を追加し、画像ダウンロード後に top-level `assets` へ record を追加できるようにした。
- `qmeta.py quote <url>` を追加し、対話入力で top-level `quotes` へ quote を記録できるようにした。
- `qmeta.py` に license 検出を追加し、HTTP `Link` header、HTML の `rel=\"license\"`、画像 XMP rights の明示 signal を記録できるようにした。
- license 検出に軽量な JSON-LD `license` 読み取りを追加し、どの signal で拾ったかを `license.detected_by` に記録するようにした。
- `qmeta.py` は registry file を最初の引数に取って REPL に入る形へ変更し、`import-bib` の既定値は registry の `target.bibliography_file` を使うようにした。
- `qmeta.py new <registry>` を追加し、対話入力で空に近い registry を生成してそのまま REPL に入れるようにした。
- `qmeta.py edit` を追加し、現在の registry JSON を OS の既定 editor で開けるようにした。
- metadata schema を `target` + top-level `assets` / `quotes` / `local_refs` / `links` / `references` へ変更し、各 record が `used_in` を持つ形へ寄せた。
- `qmeta.py link <url>` を追加し、URL を軽量な link record として top-level `links` に記録できるようにした。
- `qmeta.py` の license 記録は、明示 signal が見つかった場合だけ `license` フィールドを書くようにした。
- 雑誌サイトのような単純な URL メモは `references` ではなく `links` に寄せる運用へ整理した。
- `talk.sources.json` で `JLR2026` link を `title-slide` に紐づけ、`about-nihu` quote を対応スライドへ割り当てた。
- `ref/nihonshi-kenkyu-2026-02` で管理していた『日本史研究』2026年2月号の当該記事は `local_refs` ではなく bibliography 側へ移し、`refs.bib` に issue page ベースの metadata と `file = ../ref/nihonshi-kenkyu-2026-02` を記録した。
- タイトルスライドに `CC BY 4.0` の短いライセンス表示を追加し、詳細な適用範囲と除外対象は `talk.sources.json` の top-level `rights` に記録する形にした。
- 既存ツール比較として、`Zotero` は citation / notes / attachments、`Tropy` は研究画像 metadata、`Hypothesis` / `Recogito` は annotation、`DataLad` は dataset versioning・大きなファイル管理・provenance にそれぞれ近いと整理した。特に `DataLad` は引用や断片メモの整理先というより、参照資料や派生ファイルの追跡基盤として補完的に相性がよさそう。`quarto-metadatahelper` はそれらの中間にある project-local registry として、既存ツール連携の穴を埋める方向で育てるのがよさそう、という判断を記録した。
