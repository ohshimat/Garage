---
layout: default
title: "Recovery Media"
---

# Recovery Media

回復メディアと独立バックアップを分離して管理する．実機の回復キーやバックアップ本体は公開しない．

[システムバックアップ・復旧の概要](../Documents/SystemBackupSOP.html)を参照．

## Garage共通回復装備

| ID | 装備 | 状態 |
|---|---|---|
| [RESC-01](RESC-01.html) | 32GB USB 3.0 Rescuezilla専用起動USB（RESCUEラベル，NFCタグ） | 2026-12-27現物確認・NFC書込み完了（使用者報告）・補強済み．FIAT4500でUEFI起動成功（2026-12-28）．NFC読取り未検証 |
| [TOOLS-01](TOOLS-01.html) | Transcend 64GB USB 3.0 保守ソフトウェア用USB（起動USBと別媒体） | 現物・NFC装着・ラベル補強確認済み．2026-12-27に9件・1,640ファイル収録・SHA-256照合済み．NFC書込み・読取り・USBからの個別実行は未確認 |

## システムイメージ保管媒体

![SBK相互バックアップシステム](../Documents/SBK_MutualBackupSystem.svg)

[SVG原図](../Documents/SBK_MutualBackupSystem.svg) ／ [三媒体相互保全計画](../Documents/MutualBackupPlan.html)．正本作成実績と複製計画を区別する．

| ID | 装備・用途 | 状態 |
|---|---|---|
| [SBK-00](SBK-00.html) | I-O DATA 500GB HDD，FIAT4500 Backup 00専用 | 2026-12-28作成成功・対応範囲検証済み．NFC装着済み，URL書込み・読取り未確認．実復元未試験 |
| [SBK-01](SBK-01.html) | FIAT4500 Backup 01専用HDD | 2026-12-29対応範囲検証済み（3分）．現物写真・識別ラベル確認済み．型式・容量・NFC書込み・読取りは未確認．実復元未試験 |
| [SBK-02](SBK-02.html) | 03A〜03Dの記憶資源整備世代 | 03A〜03D全4世代作成・Verify成功（2027-01-01までの使用者報告）．2027-01-01物理ラベル確認．03D追加前約124GB |
| [SBK-03](SBK-03.html) | FIAT4500 Normal／Turbo・後続装備整備世代の正本 | 2027-01-02 `FIAT4500_Backup03Normal_20270102` と `FIAT4500_Backup03Turbo_20270102` の2イメージ作成完了．Normal対応領域Verify成功（p2非対応），Turbo Verify完了（使用者報告），物理ラベル写真確認．NFC書込み完了（2027-01-02使用者報告），読取り・実復元未確認 |
| SBK-04 | 世代横断相互保全（予定） | 新規媒体未確認・未実施 |

[Rescue Kit — 配備・準備台帳](RescueKit.html)に共通装備と準備チェックリストを集約する．

技術解説：[Rescuezilla Architecture](RescuezillaArchitecture.html) — Live USBの起動・独立復旧環境の構造．

更新日：2027-01-02．

## 保全世代番号の訂正（2026-12-31）

番号の割り当てミス：媒体を00起算で管理していたが，第3のHDDに通算台数の「03」を割り当ててしまい，SBK-02を飛ばした（使用者確認）．媒体IDのみSBK-02に訂正し，既存イメージ名は変更しない．台帳で媒体IDとイメージ名の組を管理すれば識別できるためであり，バックアップの欠落・作成失敗による欠番ではない（別個のBackup02は作成していないとの使用者説明）．

2026-12-31最終訂正：第3媒体は00起算のSBK-02（旧媒体表記SBK-03）とする．媒体番号とイメージ名は独立して管理する．使用者判断により既存Backup03A／03B／03Cのファイル名は変更せず，次回もBackup03Dとする．先に検討した02A〜02Dへのイメージ改番は採用しない．新しい第4媒体SBK-03ではBackup03から仕切り直す予定．媒体IDと実イメージ名の組で一意に識別する．作成日・検証結果・保存内容は変更しない．実ファイル名・保存先・物理ラベル・NFC URLは現物照合まで確認済みとみなさない．

詳細：[SBK-02](SBK-02.html)．

## 2027-01-01｜三媒体相互保全計画採用

[三媒体相互保全計画](../Documents/MutualBackupPlan.html)を採用．SBK-02・03・04に正本・複製を分散し，SBK-00・01の正本は維持．03D作成・Verify成功．複製は計画段階．
