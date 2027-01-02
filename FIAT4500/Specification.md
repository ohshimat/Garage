---
layout: default
title: "FIAT4500 — 仕様"
---

# FIAT4500 — 仕様

| 項目 | 実装・予定構成（2027-01-02） |
|---|---|
| ベース | Sycom Radiant VX3100B760/D4 |
| 筐体 | Fractal Design CORE 1550S Black |
| マザーボード | ASRock B760M Pro RS/D4 |
| CPU | Core i7-14700 |
| 冷却 | Noctua NH-U12S redux |
| メモリ | Samsung DDR4-3200 32GB×2（64GB），デュアルチャネル・初期受入試験合格．96GBは未試験 |
| GPU | RTX A4500 20GB（再装着・認識・映像・621.47 WHQL・Gen4 x16・簡易描画確認，Normal基本受入合格．冬季側板閉鎖負荷173.0W／70.4℃，VRAM76.0℃，アイドル復帰確認．最大負荷・夏季・長時間未検証）＋RTX A2000 12GB（固定・アイドル安定性確認・継続設置決定，初期CUDA往復転送合格・Gen4 x4確認．同時高負荷・長時間・夏季未検証） |
| SSD | Crucial P310 1TB（M2_1・C:）＋LITE-ON CA3-8D512-Q11 512GB（M2_2・P: PIT，SMART95%，基本受入完了） |
| HDD | 1TB（D:）＋8TB×2（E:・F:）＋12TB（G:）＝29TB．M2_2認識時点の公称総容量30.512TB |
| SATA | MB直結3台，拡張カード経由HDD1台・光学ドライブ1台，予備1ポート．正式配線後のHDD4台SMART・光学Blu-ray読取り試験合格（2026-12-31）．光学書込み・負荷時検証は未確認 |
| 前面拡張 | STW-3125多機能5.25インチパネル装着，A3口高速，C低速，SD/TF読み書き確認．その他4カードスロット・eSATA未検証 |
| 内部USB | USB32_5_6パネル・USB32_TC2背面C割当計画，背面増設C実装・高速動作確認．USB_3_4とTF依存性確認，USB_5_6予備計画．配線詳細は[I/O受入検査](IOAcceptance.html) |
| 保全 | SBK-02 Backup03A〜D全4世代作成・Verify完了（使用者報告）．03Dディスク増設完了版．[SBK-03](../Tools/SBK-03.html) Normal／Turboの2件作成完了（Normal対応領域Verify成功・p2非対応，Turbo Verify完了）．相互複製・実復元未確認 |
| 電源 | 750W |
| OS | Windows 11 Home（異種OS連携の検討を目的とした選択） |

## 選定理由

Micro ATXと汎用部品を採用し，既存のDDR4とGPUを活用する．性能のみでなく，電力・冷却・静音性・保守性を重視する．

メーカー参考資料：[ASRock 製品ページ](https://www.asrock.com/MB/Intel/B760M%20Pro%20RSD4/index.jp.asp)．公式画像の転載は許諾確認後．

増設・移設の詳細は[構成計画](Configuration.html)を参照する．96GB構成の混在動作は未検証．

機能分担・ストレージ名称・二重AIの物理実装構想：[機能分担アーキテクチャ](ResourceArchitecture.html)．

[A4500受入検査・全測定値・冬季冷却グラフ](A4500Acceptance.html)．Normal（A4500単独）基本受入合格．[Turbo](GCTTPilot.html)はA2000固定・初期転送・アイドル確認済み，現行採用構成．研究実負荷・同時高負荷・長時間・夏季は未検証．
