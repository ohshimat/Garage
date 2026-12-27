---
layout: default
title: "TOOLS-01 — Maintenance Software USB"
permalink: /Tools/TOOLS-01.html
---

# TOOLS-01 — Maintenance Software USB

Garage全体で共用する保守ソフトウェア資産庫．2026-12-27現物確認．

| 項目 | 内容 |
|---|---|
| 管理ID | TOOLS-01 |
| メーカー | Transcend（本体表記） |
| 容量 | 64GB（本体表記） |
| インターフェース | USB 3.0（使用者報告） |
| 外観 | 黒色筐体，青色スライダー，蛍光緑色TOOLSラベル，キーホルダー |
| 配備 | Garage共通レスキューキット |
| NFC | NFCタグ装着・蛍光テープ補強済み（使用者報告・写真）．URL書込み・読取りは未確認 |
| 状態 | 現物確認済み．収録内容・動作未検証 |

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

2026-12-27の取得作業報告に基づき，マスター側で初期計画15パッケージ中14パッケージの原本保全・台帳登録が報告されている．SD Formatterは資料保全・本体取得保留．FastCopyは原本保全段階．HWiNFOは自宅個人試用限定．その他も個別の許諾・実機検証に基づいて配備する．TOOLS-01への複製・照合は未確認．

目的別のツール選択，使用条件，基本手順は[TOOLS User Guide](ToolsUserGuide.html)を参照する．

## ディレクトリ構成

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

マスターの構成報告に基づく．Documents内のガイド・SOPはローカル配置予定．USB側は許諾確認済みの配備対象に限定する．

## 継続更新と利用ガイド

[利用ガイド](ToolsUserGuide.html)は「何をしたいか」を起点とし，適切なツール・運用版・使用可能な条件・手順へ導く．ソフトウェア管理台帳とは分離し，更新時に両者の整合を確認する．更新依頼文と取得・保全手順は[TOOLS Software Update SOP](SoftwareUpdateSOP.html)に保全する．

## 運用方針

TOOLS-01は通常のデータ用USBとして保守ソフトウェア・ISO原本・手順を保持する．RESC-01は独立起動専用として分離する．TOOLS-01を起動用ISOの書込み先として誤選択しない．初期化前には既存データの要否を確認する．バックアップ本体や秘匿情報の保存先とは分離する．機体ごとに必要なソフトウェアを選んで利用し，一律インストールは行わない．

関連：[RESC-01](RESC-01.html) ／ [Rescue Kit](RescueKit.html) ／ [Recovery Media](RecoveryMedia.html)

更新日：2026-12-27．
