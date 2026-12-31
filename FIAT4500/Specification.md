---
layout: default
title: "FIAT4500 — 仕様"
---

# FIAT4500 — 仕様

| 項目 | 実装・予定構成（2026-12-31） |
|---|---|
| ベース | Sycom Radiant VX3100B760/D4 |
| 筐体 | Fractal Design CORE 1550S Black |
| マザーボード | ASRock B760M Pro RS/D4 |
| CPU | Core i7-14700 |
| 冷却 | Noctua NH-U12S redux |
| メモリ | Samsung DDR4-3200 32GB×2（64GB），デュアルチャネル・初期受入試験合格．96GBは未試験 |
| GPU | RTX A4500 20GB（物理搭載歴あり，整備のため一時取り外し中．再装着・動作確認待ち）＋RTX A2000 12GB（Turbo採用仕様確定，装着・動作未検証） |
| SSD | Crucial P310 1TB（M2_1・C:）＋LITE-ON 512GB（M2_2・PIT予定，UEFI認識済み・健全性未確認） |
| HDD | 1TB（D:）＋8TB×2（E:・F:）＋12TB（G:）＝29TB．M2_2認識時点の公称総容量30.512TB |
| SATA | MB直結3台，拡張カード経由HDD1台・光学ドライブ1台，予備1ポート．正式配線後のHDD4台SMART・光学Blu-ray読取り試験合格（2026-12-31）．光学書込み・負荷時検証は未確認 |
| 前面拡張（予定） | 多機能5.25インチパネル（発注済み，2027-01-01到着予定）．USB・カードリーダー・eSATA，現物適合未検証 |
| 内部USB | USB32_5_6接続済み，USB32_TC2・USB_3_4・USB_5_6空き（現物確認） |
| 保全 | Backup02C作成成功（2026-12-31，A4500未装着）．Verify・実保存先未確認 |
| 電源 | 750W |
| OS | Windows 11 Home（異種OS連携の検討を目的とした選択） |

## 選定理由

Micro ATXと汎用部品を採用し，既存のDDR4とGPUを活用する．性能のみでなく，電力・冷却・静音性・保守性を重視する．

メーカー参考資料：[ASRock 製品ページ](https://www.asrock.com/MB/Intel/B760M%20Pro%20RSD4/index.jp.asp)．公式画像の転載は許諾確認後．

増設・移設の詳細は[構成計画](Configuration.html)を参照する．96GB構成の混在動作は未検証．

機能分担・ストレージ名称・二重AIの物理実装構想：[機能分担アーキテクチャ](ResourceArchitecture.html)．
