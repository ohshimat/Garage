---
layout: default
title: "SBK-03 — FIAT4500 段階別システム保全"
permalink: /Tools/SBK-03.html
---

# SBK-03 — FIAT4500 段階別システム保全

[FIAT4500整備手帳](../FIAT4500/MaintenanceLog.html)の2026-12-30〜31の記録から，世代03の実績・予定を集約する．物理媒体IDとイメージの枝番号を区別する．

| イメージ世代 | 保全時の段階 | 作成・検証状況 |
|---|---|---|
| 03A | アカウント整備・Microsoft 365導入段階，GPU移設前 | 2026-12-30 15:56 JST 作成・Verify成功の報告 |
| 03B | HDD増設・ドライブ文字確定，30TB・SATA拡張カード装着段階 | 2026-12-30作成成功，Verify未報告 |
| 03C | 64GB初期受入・30TB・SATA正式配線・光学読取り初期検証完了，A4500一時取り外し中，M2_2増設前 | 2026-12-31作成成功，Verify未報告 |
| 03D（案） | 多機能フロントパネル・GPU等の装着・動作確認後 | 計画段階 |
| 04（案） | 研究環境構築段階 | 計画段階 |

03A・03Bは同一媒体SBK-03に別イメージとして保持する方針が記録されている．実際の保存媒体・型式・容量・保存名・所要時間・領域別検証結果は個別に照合が必要．03Cの実保存先は未確認．NFC装着・URL登録・読取りも未確認．全世代で実復元未確認．

03A・03Bを上書きせず保持する．D: DOCKは最新システム保全用の内蔵領域であり，外部世代保全の代替ではない．データHDDの保全とは別系統とする．詳細な手順は[System Backup SOP](../Documents/SystemBackupSOP.html)を参照する．

関連：[Recovery Media](RecoveryMedia.html) ／ [SBK-00](SBK-00.html) ／ [SBK-01](SBK-01.html) ／ [SBK-02（照合待ち）](SBK-02.html) ／ [FIAT4500構成](../FIAT4500/Configuration.html)
