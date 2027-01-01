---
layout: default
title: "BENCH-02 — SD／microSD基準媒体"
---

# BENCH-02 — SD／microSD基準媒体

2027-01-01採用・ボリュームラベル確認済み．microSDカード＋SD変換アダプタ（使用者確認），64GB級（CDM表示59GiB），メーカー・型番・カード規格・公称容量は現物確認待ち．NFC装着・書込み未確認．

同一カードをアダプタ経由SD/MMCと直接TFで使用し，経路差を比較する．CrystalDiskMark 9.0.4 x64 [Admin]，3回・1GiB，MB/s，R/W＝Read/Write． 使用率1%（1/59GiB）．

| 接続経路 | SEQ1M Q8T1 R/W | SEQ1M Q1T1 R/W | RND4K Q32T1 R/W | RND4K Q1T1 R/W |
|---|---:|---:|---:|---:|
| SDアダプタ経由 | 25.93 / 13.39 | 25.95 / 13.61 | 6.25 / 3.55 | 6.06 / 3.40 |
| TF直接 | 25.97 / 14.05 | 25.79 / 13.63 | 6.25 / 3.51 | 5.93 / 3.29 |

FIAT4500で両経路の認識・読み書き確認．USB_3_4切断時にTF認識せず．再接続後のTF回復は明示報告なし．詳細：[I/O装備受入検査](../FIAT4500/IOAcceptance.html)．

関連：[I/O検査標準手順](../Documents/IOBenchmarkSOP.html) ／ [BENCH-01](BENCH-01.html)．
