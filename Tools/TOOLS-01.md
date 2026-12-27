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

## 収録予定ソフトウェア

| 名称 | 用途 | 状態 |
|---|---|---|
| balenaEtcher | 起動用ISOのUSB書込み | 収録予定 |
| Rescuezilla ISO | RESC-01の再作成・更新用原本 | 収録予定 |
| SD Memory Card Formatter | SDカード初期化 | 収録予定 |
| FastCopy | ファイルコピー・照合 | 収録予定 |
| WinMerge | ファイル・フォルダ比較 | 収録予定 |

各ソフトウェアの取得元，版，取得日，対応OS，チェックサム（提供時）を記録する．配布条件を確認し，実行ファイルの安全性を確認する．

## ディレクトリ構成案

~~~text
TOOLS/
├── README.md
├── BootMedia/
│   ├── balenaEtcher/
│   └── ISO/
├── Storage/
│   └── SDFormatter/
├── FileManagement/
│   ├── FastCopy/
│   └── WinMerge/
├── Diagnostics/
├── Network/
└── Documents/
~~~

## 継続更新と利用ガイド

利用ガイドは「何をしたいか」を起点とし，適切なツール・運用版・手順へ導く．ソフトウェア管理台帳とは分離し，更新時に両者の整合を確認する．更新依頼文と取得・保全手順は[TOOLS Software Update SOP](SoftwareUpdateSOP.html)に保全する．

## 運用方針

TOOLS-01は通常のデータ用USBとして保守ソフトウェア・ISO原本・手順を保持する．RESC-01は独立起動専用として分離する．TOOLS-01を起動用ISOの書込み先として誤選択しない．初期化前には既存データの要否を確認する．バックアップ本体や秘匿情報の保存先とは分離する．機体ごとに必要なソフトウェアを選んで利用し，一律インストールは行わない．

関連：[RESC-01](RESC-01.html) ／ [Rescue Kit](RescueKit.html) ／ [Recovery Media](RecoveryMedia.html)

更新日：2026-12-27．
