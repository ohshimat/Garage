---
layout: default
title: "SBK-01 — FIAT4500 Backup 01"
permalink: /Tools/SBK-01.html
---

# SBK-01 — FIAT4500 Backup 01

FIAT4500のWindows初期設定後の基本環境を保存した世代01のシステムイメージ保管媒体．2026-12-29作成．[SBK-00](SBK-00.html)とは別世代として保持し，随時更新用媒体と区別する．

![SBK-01 現物・識別ラベル](images/RecoveryMedia/SBK-01_01.jpg)

| 項目 | 内容 |
|---|---|
| 管理ID | SBK-01 |
| 対象機体 | [FIAT4500](../FIAT4500/) |
| 保存媒体 | 専用HDD（型式・公称容量・ファイルシステム・SMART詳細は未確認） |
| イメージ名 | `FIAT4500_Backup01_20261229` |
| 作成・検証ツール | Rescuezilla |
| 作成結果 | イメージ作成済み（検証画面で確認）．作成時のSummary・所要時間・圧縮設定・実容量は未確認 |
| 検証結果 | 対応3領域成功，sfdiskパーティション一覧ファイルの存在確認．MSRはraw dd検証非対応．3.0分 |
| NFC | 固定URL発行．円形の識別ラベル装着を写真で確認．NFCタグとしての機能・URL書込み・読取りは未確認 |
| 現物写真 | 2026-12-29登録．銀色のヘアライン外装，白色円形ラベルにSBK 01表記 |

## 保存時の基本環境

| 項目 | 状態 |
|---|---|
| Windows | Windows 11 Home |
| OOBE | 完了，デスクトップ・設定画面への到達確認 |
| デバイス名 | Fiat4500（使用者報告） |
| キーボード設定・OSライセンス条項同意 | 完了（使用者報告） |
| Windowsユーザー | Microsoftアカウントで登録（使用者報告） |
| ライセンス認証 | 初回確認で0xC004F211．付属キー入力後の最終状態は未確認 |
| Windows Update | 更新工程実施の報告あり．完了・再起動要求の有無は未確認 |
| デバイス暗号化・回復キー保全 | 未確認 |
| OneDrive・Windows Backup等の関連付け | 未確認 |
| メモリ・GPU等の移設 | 未実施（構築計画上） |

Windowsへのサインイン，OSライセンス，クラウド同期，暗号化・回復キーを区別して管理する．ローカルアカウントへの切替は検討事項であり，この世代に実施済みとは扱わない．個人のアカウント名・メールアドレス・キー等は公開しない．

## Verify Image — 実機確認（2026-12-29）

検証対象：`/mnt/backup/FIAT4500_Backup01_20261229/parts`．

| 項目 | 結果 |
|---|---|
| sfdiskパーティション一覧 | ファイル存在確認 |
| nvme0n1p1（EFI） | ファイルシステムイメージ検証成功 |
| nvme0n1p2（Microsoft予約領域） | raw ddイメージ検証非対応 |
| nvme0n1p3（Windows） | ファイルシステムイメージ検証成功 |
| nvme0n1p4（回復領域と推定） | ファイルシステムイメージ検証成功 |

領域の用途はBackup 00の構成との対応に基づく．検証画面上の所要時間は3.0分．MSRの警告は検証機能の制約であり，作成失敗を示すものではない．実復元・復元後の起動は未試験．

## 保管・利用

- 世代01は上書きせずオフライン保管する．最新状態は別世代・別媒体に保存する．
- 初期設定後の復旧基準点候補とするが，認証・更新・暗号化・正常再起動の最終確認を残す．
- 復元前に対象SSDと回復情報を確認する．実復元試験には元SSDを隔離し，消去可能な予備SSDを使用する．
- SBK-00の初期設定再開障害と回復手順は[SBK-00](SBK-00.html)に記録済み．SBK-01の復元で同様の障害が生じないことは未検証．
- バックアップ本体・個人情報・ライセンス・回復キーは非公開で管理する．

## NFC固定URL

[https://ohshimat.github.io/Garage/Tools/SBK-01.html](https://ohshimat.github.io/Garage/Tools/SBK-01.html)

タグ装着・URL書込み後，スマートフォンで読取りとページ表示を確認する．物理媒体IDと参照先は固定し，検証履歴を追記する．

関連：[SBK-00](SBK-00.html) ／ [Recovery Media](RecoveryMedia.html) ／ [Rescue Kit](RescueKit.html) ／ [System Backup SOP](../Documents/SystemBackupSOP.html) ／ [FIAT4500整備手帳](../FIAT4500/MaintenanceLog.html)

更新日：2026-12-29．
