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

| ID | 装備・用途 | 状態 |
|---|---|---|
| [SBK-00](SBK-00.html) | I-O DATA 500GB HDD，FIAT4500 Backup 00専用 | 2026-12-28作成成功・対応範囲検証済み．NFC装着済み，URL書込み・読取り未確認．実復元未試験 |
| [SBK-01](SBK-01.html) | FIAT4500 Backup 01専用HDD | 2026-12-29対応範囲検証済み（3分）．現物写真・識別ラベル確認済み．型式・容量・NFC書込み・読取りは未確認．実復元未試験 |

| [SBK-02](SBK-02.html) | 02A／02B／02Cの段階別イメージ | 02A作成・Verify成功，02B・02C作成成功（Verify未報告）．実保存先・実復元等は個別照合待ち |

[Rescue Kit — 配備・準備台帳](RescueKit.html)に共通装備と準備チェックリストを集約する．

技術解説：[Rescuezilla Architecture](RescuezillaArchitecture.html) — Live USBの起動・独立復旧環境の構造．

更新日：2026-12-31．

## 保全世代番号の訂正（2026-12-31）

2026-12-31訂正：第3媒体は00から数えてSBK-02であるため，従来のSBK-03をSBK-02へ振り直した（使用者確認）．旧03A／03B／03Cは正式02A／02B／02C，旧03D案は02D案，旧04案は03案とする．作成日・検証結果・保存内容は変更しない．過去のイメージ名・物理ラベル・NFC URLは現物照合まで変更済みとみなさない．

詳細：[SBK-02](SBK-02.html)．
