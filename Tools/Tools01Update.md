---
layout: default
title: "TOOLS-01 差分更新・利用方法リンク"
permalink: /Tools/Tools01Update.html
---

# TOOLS-01 差分更新・利用方法リンク

Version 1.0｜2027-01-02｜使用者指定の運用標準．Windows実機試験・USB書込み未実施．

## 1．フォルダ単位の利用方法リンク

各ツールのフォルダにWindows Internet Shortcut `Usage.url` を配置する．ダブルクリックでGarageの対象ツールの利用条件・操作手順を開く．TOOLS直下の `TOOLS-Usage.url` は全体ガイドを開く．オンライン閲覧にはネット接続が必要であり，ローカルの説明書・配布原本は保持する．リンクだけのフォルダはソフトウェア配備済みとはみなさない．

| マスター相対フォルダ | リンク先 |
|---|---|
| `Storage/CrystalDiskInfo/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-crystaldiskinfo) |
| `Storage/CrystalDiskMark/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-crystaldiskmark) |
| `Storage/H2testw/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-h2testw) |
| `Storage/SDFormatter/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-sdformatter) |
| `BootMedia/balenaEtcher/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-etcher) |
| `BootMedia/Rufus/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-rufus) |
| `BootMedia/ISO/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-rescuezilla) |
| `FileManagement/FastCopy/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-fastcopy) |
| `FileManagement/WinMerge/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-winmerge) |
| `FileManagement/7-Zip/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-7zip) |
| `DataRecovery/TestDisk-PhotoRec/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-testdisk-photorec) |
| `Hardware/CPU-Z/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-cpu-z) |
| `Hardware/GPU-Z/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-gpu-z) |
| `Hardware/HWiNFO/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-hwinfo) |
| `System/Sysinternals/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/FIAT4500_Tools_Use_Guide.html#tool-sysinternals) |
| `Hardware/GCTT/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/GCTT.html) |
| `Hardware/GCTT/1.0/Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/GCTT.html) |
| `TOOLS-Usage.url` | [利用方法](https://ohshimat.github.io/Garage/Tools/ToolsUserGuide.html) |

## 2．更新ツール

[update_tools01.ps1](https://raw.githubusercontent.com/ohshimat/Garage/main/Tools/software/update_tools01.ps1) ／ [tools01_manifest.csv](https://raw.githubusercontent.com/ohshimat/Garage/main/Tools/software/tools01_manifest.csv) ／ [README](https://raw.githubusercontent.com/ohshimat/Garage/main/Tools/software/README_Update_TOOLS01.txt)．[ソースフォルダ](https://github.com/ohshimat/Garage/tree/main/Tools/software)．

TOOLSマスター直下に配置する．USB側から実行しない．既存マスターの絶対パスは現物に合わせる．GCTTの完全配備パッケージを先に展開する．Hは例で，対象のドライブ文字を現物確認する．

~~~powershell
.\update_tools01.ps1 -DriveLetter H
.\update_tools01.ps1 -DriveLetter H -Apply
~~~

初回は書込みなしのプレビュー．USBバス・ボリュームラベル（TOOLSまたはTOOLS-01）・ディスク属性を確認し，表示された個体を照合してから確認文字列を入力する．対象を自動選択しない．既存ファイルのSHA-256一致は書込みなし．異なる既存ファイルは標準では保持・CONFLICTとする．承認後に限り `-Apply -ReplaceChanged` で旧ファイルをマスターのUpdateBackupsへ複製・SHA-256照合してから置換する．途中失敗時はログと旧版を確認する．無関係なファイルは削除しない．UpdateLogsはマスターに保存する．コピー中にUSBを抜かない．

## 3．配備許可の管理

`tools01_manifest.csv` でFile（個別ファイル），Tree（承認された版別フォルダの全ファイル），Link（既存・配備予定フォルダ内の.url）を指定する．初期設定はGCTT完全パッケージ10ファイルとリンクのみ．他のソフトの全コピーは許諾・版・検証状態の確認後に明示的に追記する．Treeには機密情報・キー・実行ログ・未承認版を含めない．SoftwareInventory.csvは検証後に現物と照合し手動更新する．インターネットからの取得・インストール・削除・ミラーは行わない．実行ポリシーと管理組織の制限を尊重する．

実機検証はプレビュー→GCTTの追加→再実行でSAME→旧版競合・ログ確認の順に行う．未検証のため実運用の確定は検証後とする．
