---
layout: default
title: "TOOLS-01 — Maintenance Software USB"
permalink: /Tools/TOOLS-01.html
---

# TOOLS-01 — Maintenance Software USB

FIAT4500専用の保守ソフトウェア収録媒体．準備・照合後は1台にひも付けて使用し，貸出用・共同配布用とはしない．2026-12-27現物確認．

| 項目 | 内容 |
|---|---|
| 管理ID | TOOLS-01 |
| メーカー | Transcend（本体表記） |
| 容量 | 64GB（本体表記） |
| インターフェース | USB 3.0（使用者報告） |
| 外観 | 黒色筐体，青色スライダー，蛍光緑色TOOLSラベル，キーホルダー |
| 配備 | FIAT4500専用（貸出用ではない） |
| NFC | NFCタグ装着・蛍光テープ補強済み（使用者報告・写真）．URL書込み・読取りは未確認 |
| 状態 | 9件を配備しファイル照合済み．FIAT4500での動作は未試験 |

![TOOLS-01 表面：TOOLSラベル](images/RecoveryMedia/TOOLS-01_01.jpg)

![TOOLS-01 裏面：Transcend・64GB表記](images/RecoveryMedia/TOOLS-01_02.jpg)

## 整備履歴：ラベル補強（2026-12-27）

NFCタグの端が剥がれないよう，蛍光緑のTOOLS識別テープを筐体側面まで回して補強した．補強前の写真も履歴として保持する．補強後の読取りは未確認．

![TOOLS-01 補強後](images/RecoveryMedia/TOOLS-01_03.jpg)

共通の装着上の注意は[Rescue Kit](RescueKit.html)を参照．

## NFC参照先（固定URL）

[https://ohshimat.github.io/Garage/Tools/TOOLS-01.html](https://ohshimat.github.io/Garage/Tools/TOOLS-01.html)

上記URLをNFCタグに登録する．認証情報・回復キー等はタグや公開台帳に記録しない．

## ソフトウェア資産庫の準備状況

2026-12-27に9件・1,640ファイルを収録し，複製後のSHA-256を全件照合した．ファイルの照合と機体上の実行検証は別である．FastCopyは4.2.2のインストーラー原本のみ．SD Formatterは資料のみ，HWiNFOは自宅での個人試用に限定し，このUSBには収録していない．

現在の対象・利用条件・機体で直接取得するものは[FIAT4500 保守ツール利用ガイド](FIAT4500_Tools_Use_Guide.html)を参照する．

## ディレクトリ構成（マスター側）

~~~text
TOOLS/
├── README.md
├── SoftwareInventory.csv
├── BootMedia/
│   ├── balenaEtcher/
│   ├── Rufus/
│   └── ISO/
├── Storage/
│   ├── H2testw/
│   ├── CrystalDiskInfo/
│   ├── CrystalDiskMark/
│   └── SDFormatter/
├── FileManagement/
│   ├── FastCopy/
│   ├── WinMerge/
│   └── 7-Zip/
├── Hardware/
│   ├── CPU-Z/
│   ├── GPU-Z/
│   ├── GCTT/1.0/
│   └── HWiNFO/
├── System/
│   └── Sysinternals/
├── DataRecovery/
│   └── TestDisk-PhotoRec/
├── Network/
└── Documents/
    ├── ToolsUserGuide.md
    └── SoftwareUpdateSOP.md
~~~

上図はマスター側の構成であり，台帳・管理文書・未配備ソフトを含む．USB側は用途別ガイドの「USB配備済み」の項目に限定する．

## 継続更新と利用ガイド

[利用ガイド](ToolsUserGuide.html)は「何をしたいか」を起点とし，適切なツール・運用版・使用可能な条件・手順へ導く．ソフトウェア管理台帳とは分離し，更新時に両者の整合を確認する．更新依頼文と取得・保全手順は[TOOLS Software Update SOP](SoftwareUpdateSOP.html)に保全する．

## 運用方針

TOOLS-01は通常のデータ用USBとして保守ソフトウェア・ISO原本・手順を保持する．RESC-01は独立起動専用として分離する．TOOLS-01を起動用ISOの書込み先として誤選択しない．初期化前には既存データの要否を確認する．バックアップ本体や秘匿情報の保存先とは分離する．機体ごとに必要なソフトウェアを選んで利用し，一律インストールは行わない．

関連：[RESC-01](RESC-01.html) ／ [Rescue Kit](RescueKit.html) ／ [Recovery Media](RecoveryMedia.html)

更新日：2026-12-27．

### 2026-12-31追記：実機利用記録との区別

[FIAT4500整備手帳](../FIAT4500/MaintenanceLog.html)にCrystalDiskInfo・CrystalDiskMark・CPU-Z等の実機利用結果が記録されている．これは機体上での動作実績であり，TOOLS-01から直接実行したことや現在のUSB全収録内容を証明しない．初期9件の収録・照合記録は維持し，現行媒体と利用経路は別途照合する．

## 2027-01-01夜｜現物とマスターの照合

使用者提示のH: TOOLS直下にはBootMedia，DataRecovery，FileManagement，Storageの4フォルダがあり，Hardwareはなかった．GPU-ZはUSB未配備．旧MousePro27の1TB HDD＝現FIAT4500 D:DOCKにマスター原本が残存することを使用者確認．従来記録の相対パスはマスター用である．GPU-Z2.72.0のFIAT4500上での実行を確認したが絶対起動パス未確認．G: GARAGEへのVerifyコピー，E: EMBASSY保全，USBへの追加配備は未報告．利用許諾・配備条件の確認を継続し，未配備のツールを配備済みとみなさない．

2027-01-02追記：携行時の管理先として[PIT KIT-01](PIT-KIT-01.html)を登録．個別管理ID・NFC・配備条件は維持する．実収納の照合は未確認．

## 2027-01-02｜GCTT追加配備

使用者がTOOLS-01への追加を指定．[GCTT Ver.1.0](GCTT.html)のGPU-Inventory.ps1，GPU-Monitor.ps1，GCTT.ps1を `Hardware/GCTT/1.0/` に配備する．GitHubにソース登録，原型実機検証済み・配布版再試験待ち．実USB・ローカルマスターへの複製・ハッシュ照合・SoftwareInventory.csv追記は未確認．既存9件の配備記録は維持．GPU-Z本体は同梱しない．

## 2027-01-02｜利用方法リンクと差分更新

各ツールフォルダに `Usage.url` を配置し，Garageの該当手順を直接参照する．マスター直下に `TOOLS-Usage.url`，`update_tools01.ps1`，`tools01_manifest.csv` を置く．[更新・配備手順](Tools01Update.html)．初期許可対象はGCTT完全パッケージとリンクのみ．現物書込み・更新スクリプトのWindows実機検証は未実施．
