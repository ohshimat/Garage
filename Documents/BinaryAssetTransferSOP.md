---
layout: default
title: "Binary Asset Transfer SOP — バイナリ資産の無劣化転送・保全"
permalink: /Documents/BinaryAssetTransferSOP.html
---

# Binary Asset Transfer SOP

Version 1.0｜2027-01-02｜Chat-to-GitHub Workflowの補助手順．FIAT4500 Interceptor Editionで実証した障害切り分け・分割登録・復元方法を再利用する．

**転送のために原本の品質を変更しない．接続障害と転送障害を区別し，検証可能な共有記憶として保全する．**

## 1．適用範囲と経路選択

PNG・JPEG・PPTX・ZIP等の公開／保全許可済みバイナリが対象．通常は単一ファイルのGit Blobを優先し，失敗時の代替経路として分割保全を採用する．巨大なシステムイメージや継続的な大容量データは対象外とし，ローカル独立媒体等の適切な保全方法を選ぶ．

| 経路 | 選択条件 |
|---|---|
| 直接転送 | 実バイトを取得でき，一括Blob登録が正常に完了する場合 |
| 内部テキスト中継 | 実行環境とコネクタの間で直接バイトを渡せない場合．[既存Workflow第5.3節](ChatToGitHubWorkflow.html) |
| 承認済み一時中継＋分割 | 内部経路が困難で，一時中継の利用許可があり，一括送信が失敗する場合 |

外部中継は既定にしない．既存のGoogle Drive接続を使う場合も対象ファイル・公開範囲・中継先を確認し，利用者の承認を得る．共有権限を変更しない．個人情報・研究機密・ライセンス制限のある資料を公開リポジトリへ送信しない．元の参照写真と生成成果物を区別する．認証情報・一時ファイルID・非公開URLをSOPや公開リポジトリに記載しない．

## 2．標準工程

| ID | 工程 | 完了条件 |
|---|---|---|
| B01 | 接続確認 | GitHubの対象repo／branch／最新commit／treeを読み出す．読取成功と書込許可を区別 |
| B02 | 原本確定 | 正確な生成／添付ファイルを特定し，バイト数・SHA-256・Git Blob SHA-1を原本から取得．必要なら安全な公開用ファイル名を定める |
| B03 | バイト受け渡し | 直接経路優先．承認済み一時中継の場合は中継バイト数・SHA-256が原本と一致 |
| B04 | 単一Blob試行 | Base64を機械的に渡し，戻りBlob SHAが原本と一致した場合は単一ファイルで登録 |
| B05 | 分割 | 一括転送に通信エラー等が出た場合のみ．既定300,000 byte/片（Base64 400,000文字）．最後の片は残量．原本・片ごとのハッシュと順序をmanifestに記録 |
| B06 | 分割転送 | 各片のcreate_blob(encoding=base64)を実行し，独立計算のGit Blob SHAと比較．不一致の片はTreeに入れない |
| B07 | 登録 | 最新Treeを基準に全片・manifest・復元手順・必要な閲覧ページを一つのcommitへ追加．expected SHA付きRef更新，force=false |
| B08 | 読み戻し | 更新後のbranch，対象パス，片数，片のサイズ・Blob SHA，総サイズ，manifestを照合 |
| B09 | 復元検証 | 登録先から再取得した全片を順に連結し，原本SHA-256・サイズを照合．ローカル復元とブラウザ表示を別々に確認 |
| B10 | 後処理・継承 | 必要な保全確認後，今回作成した中継コピーのみ整理．原本・参照写真・既存ユーザーファイルは維持．commit・リンク・未確認工程を報告 |

通信エラーは認証エラーと同一視しない．一括転送失敗時に繰り返し再認証・強制更新を行わない．300,000 byteは今回の成功実績から採用した保守的な初期値であり，GitHubやコネクタの公式最大サイズではない．別環境では小さくするなど条件を検証する．分割は原本の分割であって画像の再圧縮ではない．

## 3．ローカル汎用ツール

[binary_archive.py（ソース）](https://raw.githubusercontent.com/ohshimat/Garage/main/Documents/scripts/binary_archive.py)．Python 3.8以降・標準ライブラリのみ．分割，照合，原本復元を提供．ローカルの既存ファイルを直接GitHubへ転送するプログラムではない．本ツールはメモリ使用量を考慮し64MiB以下の非空ファイルに限定（GitHubの制限とは無関係）．

~~~powershell
python binary_archive.py split .\poster.png .\poster_archive --filename Poster_20270102.png
python binary_archive.py verify .\poster_archive
python binary_archive.py restore .\poster_archive
~~~

WindowsではPython本体が利用できることを確認する．既存archiveディレクトリの上書きはしない．出力はASCII basenameとし，原本は変更しない．復元先に同一ファイルがあれば再照合のみ，異なる既存ファイルは保全したまま中止．破損片・サイズ違い・順序違い・ハッシュ不一致も中止．信頼できる承認済みmanifestを使い，非公開資料を誤ってcommitしない．

構造：

~~~text
poster_archive/
  manifest.json
  parts/
    part-01.bin
    part-02.bin
    ...
~~~

manifestの形式名は `Garage split binary archive v1`．原本のfilename，media_type，created，size，sha256，git_blob_sha1，順序付きparts（file・size・sha256・git_blob_sha1）を含める．必要に応じwidth・height等のメタデータを追加する．Git Blob SHA-1は通常のファイルSHA-1と異なり，`SHA1(ASCII("blob " + decimal_size + NUL) || bytes)`．SHA-256は原本バイトのみを対象とする．

## 4．コネクタ経由での再現手順

現在の接続実装における操作例（実行時の利用可能な仕様を確認する）．コネクタのバイト受け渡しに必要なデータは機械的に扱い，Base64の全文を会話に出力・転記しない．

1. GitHubのbranchをfetchし，最新commitとtreeを取得．B02でローカル原本のハッシュを計算．
2. 今回の代替経路では，生成ファイルの確定IDをfiles管理機能のupload source_file_refに指定し，既存のGoogle Driveへ今回専用の新規一時コピーを作った．戻された正確なファイルIDを使用．上書き・共有権限変更なし．将来は承認済みの場合のみ実施する．
3. Driveのget_file_metadataでファイルID・名前・MIME・サイズ・利用可能なSHA-256を確認．fetch(download_raw_file=true, include_base64=true)のbounded compatibility経路で原本Base64を取得した．実際の戻りフィールドのサイズ・SHA-256名の差を吸収する．中継ハッシュが取得不能ならバイトから独立計算し，不一致・欠落・上限エラー時は中止または許可済み別経路へ．一時URLを公開しない．
4. Base64長は `4 * ceil(original_size / 3)` と一致することを確認．一括送信で失敗した場合は，300,000バイト境界に対応する400,000文字ごとに切る．バイト分割長が3の倍数であるため最終片以外にBase64 paddingは生じない．元データの各片を独立にBase64化してもよい．
5. 各片をcreate_blob(repository_full_name,content,encoding="base64")に渡す．戻りSHAをローカルで計算済みの片SHAと比較する．今回は1片の成功を先に確認し，残りを少数ずつ並行転送した．呼出回数・サイズ制限に応じ逐次転送でもよい．再開時は検証済み片を再利用し，不確かな片を再照合．
6. 全片成功後，create_treeのtree_elementsへ `{path,mode:"100644",type:"blob",sha:verified_blob_sha}` で登録．manifestやMarkdownはUTF-8 contentとして追加．create_commit(parent_sha=最新HEAD)→update_ref(expected_sha=最新HEAD,force=false)．競合時は取得し直して整合させる．
7. HEADとrecursive treeを再取得し，manifestの全片のパス・サイズ・Blob SHAと照合．GitHub側から実バイトを取得できる場合はcloneまたはfetch_file(encoding="base64")等で再構成し，SHA-256で原本照合する．確認した範囲を報告する．
8. 表示用HTML・JavaScriptは必要に応じて追加．ブラウザのHTTPS上で各片をfetchし，Web Cryptoで各SHA-256と連結後のSHA-256を検証してからBlob URLで表示・保存．信頼できる画像形式のみ表示し，任意バイナリはダウンロードとする．復元失敗時は明示し，未検証データを正常画像として扱わない．
9. 中継コピーは必要な保全確認の後でのみ，今回作成したIDを照合してゴミ箱等の復元可能な方法で整理する．既存原本や他のファイルは削除しない．

## 5．実証記録：FIAT4500 Interceptor Edition

| 項目 | 結果 |
|---|---|
| 原本 | PNG 1024×1536，3,566,510 byte |
| 中継 | Google Drive一時コピー，SHA-256原本一致 |
| 一括Blob | Base64 4,755,348文字でHTTP/2 body読取エラー．原因の詳細／公式上限は未確定 |
| 分割Blob | 300,000 byte ×11＋266,510 byte ×1．全12片の戻りGit Blob SHAと独立計算値一致 |
| 登録 | commit `da7951c8afac722ad7b0fde9e9d84bae9147f5f0`．mainのtreeを再取得し全12片のパス・サイズ・SHA一致 |
| 原本SHA-256 | `9e608133e8e36a837de57b75fe842fc90bf0de8a8602495279b23436285e3e09` |
| Git Blob SHA-1（原本の計算値） | `d2e469a1617f77431f969b533d41caf04b49b85c`（単一Blobとして登録したという意味ではない） |
| 復元ツールのローカル試験 | 本SOP付属binary_archive.pyで実画像を分割→verify→restore→原本と全バイトcmp一致．再復元の同一ファイル保持，1byte破損検出，異なる既存出力の上書き拒否も成功．再計算した全12片のSHA-256・Git Blob SHAは既存manifestと一致 |
| 公開ページ | 復元・SHA-256確認・保存用JSを登録済み．実ブラウザ表示・GitHubから取得した実バイトによる完全復元は未確認 |
| 中継後処理 | 今回作成した一時コピーをゴミ箱へ移動成功．元参照写真は公開していない |

実証資料：[ポスター公開ページ](../FIAT4500/Interceptor.html) ／ [原本マニフェスト](../FIAT4500/manual/interceptor/manifest.json) ／ [既存専用復元スクリプト](../FIAT4500/manual/interceptor/restore.py) ／ [ブラウザ復元JS](../FIAT4500/manual/interceptor/poster.js)．

## 6．アカリへの定型再開指示

> GarageのBinaryAssetTransferSOP.mdおよびChatToGitHubWorkflow.mdの最新版を参照してください．指定したファイルの原本を変更せず，公開・保全の許可範囲を確認し，まず接続と直接転送を検証してください．転送エラーの場合は必要に応じて承認済みの中継・分割方法を採用し，原本・各片のハッシュ，順序，登録後のTree照合，復元検証を記録してください．一時中継の作成・整理は今回のファイルだけに限定し，既存ファイルや共有権限を変更しないでください．結果と未確認事項を報告してください．

## 7．検証範囲と継承

ローカルの汎用分割・復元試験とGitHubへの実データ分割登録・Tree照合は成功．別チャット・別種のファイル・実ブラウザ・Windowsでの汎用ツール実行は追加検証対象．同一条件での再現性を検証し，失敗条件を追記する．このSOPは経験をProtocolへ還元し，接続機構（Harness）を再利用可能にする実践例である．
