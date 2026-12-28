---
layout: default
title: "SBK-00 — FIAT4500 Backup 00"
permalink: /Tools/SBK-00.html
---

# SBK-00 — FIAT4500 Backup 00

FIAT4500の初期設定完了前のシステムイメージを保管する専用媒体．2026-12-28作成．世代固定のオフライン保管用とし，随時更新用媒体と区別する．

![SBK-00 現物・識別ラベルとNFCタグ](images/RecoveryMedia/SBK-00_01.jpg)

| 項目 | 内容 |
|---|---|
| 管理ID | SBK-00 |
| 媒体 | I-O DATA HDPX-UT，USB 3.0 HDD，公称500GB（Rescuezilla表示465.8GB） |
| ファイルシステム | NTFS |
| 対象機体 | [FIAT4500](../FIAT4500/) |
| 保存状態 | Windows初回起動済み・OOBEライセンス同意前，初期設定未完了．厳密な初回電源投入前ではない |
| イメージ名 | `FIAT4500_Backup00_20261228` |
| 作成ツール | Rescuezilla（[RESC-01](RESC-01.html)からUEFI起動） |
| 圧縮 | gzip，レベル6 |
| 作成結果 | 全4パーティション保存成功，2.0分 |
| 検証結果 | 対応する3領域のイメージ検証成功，パーティションテーブルファイルの存在確認．MSRのraw ddイメージは検証非対応，2.0分 |
| NFC | タグ装着済み（2026-12-28，使用者報告・写真確認）．URL書込み・読取り未確認 |

## 保存対象・検証

コピー元：Crucial P310 1TB NVMe SSD（CT1000P310SSD8）．

| 領域 | 表示容量 | 作成 | Verify Image |
|---|---:|---|---|
| EFI | 200MB | 成功 | 成功 |
| Microsoft予約領域（MSR） | 16MB | 成功 | 非対応（raw dd） |
| Windows（NTFS） | 930.4GB | 成功 | 成功 |
| 回復領域（推定，NTFS） | 965MB | 成功 | 成功 |

作成と検証の合計は4.0分（操作時間を除く）．実イメージ容量，媒体のSMART詳細，独立複製，実復元・起動試験は未確認．検証の非対応警告は作成失敗とは区別する．

## 保管・利用

- 本媒体の世代00を上書きせず，通常は取り外して保管する．最新世代は別媒体に保存する．
- 復元前に対象ディスクを照合し，実復元試験には消去可能な予備SSDを用いる．
- 物理媒体のIDとURLは固定し，点検・検証履歴を追記する．
- バックアップ本体，シリアル番号，回復キー，ライセンス情報等は公開しない．

## NFC固定URL

[https://ohshimat.github.io/Garage/Tools/SBK-00.html](https://ohshimat.github.io/Garage/Tools/SBK-00.html)

タグ書込み後にスマートフォンで読取り・表示を確認する．金属筐体で読取りが不安定な場合は耐金属タグ等を検討する．

関連：[Recovery Media](RecoveryMedia.html) ／ [Rescue Kit](RescueKit.html) ／ [System Backup SOP](../Documents/SystemBackupSOP.html) ／ [FIAT4500整備手帳](../FIAT4500/MaintenanceLog.html)

更新日：2026-12-28．
