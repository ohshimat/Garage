---
layout: default
title: "FIAT4500 Turbo — A2000 CUDA転送試験"
---

# FIAT4500 Turbo — A2000 CUDA転送試験

2027-01-02｜原型の実機検証記録．A2000を仮装着し，Windows通常起動・両GPU認識を使用者確認．30cmライザーで接続，ケーブル剛性により取り回しが厳しく40cmは改善候補（未採用）．固定・絶縁・側板閉鎖・長時間負荷は別途確認．

15:06:23 NVIDIA-SMI 621.47 / KMD 621.47 / CUDA UMD 13.5，WDDM．CUDA Toolkit導入を示す値ではない．GPU0 A4500 01:00.0 Display Active On，37℃，16W/200W，400/20470MiB，1%，P8．GPU1 A2000 12GB 06:00.0 Display Active Off，29℃，3W/70W，9/12282MiB，0%，P8．両ファン30%，ECC Off．GPU-Zでも同一ドライバー版を確認．

PCIe query：A4500 current Gen1 x16，max Gen4 x16．A2000 current Gen1 x4，max Gen4 x16（GPU側最大表示）．GPU-Z Render TestではA4500負荷上昇，A2000変化なしを使用者確認．描画負荷がA2000に掛かったとは扱わない．Python本体未確認，WindowsAppsエイリアスのみ，pyなし．nvcuda.dll・64bit PowerShell確認後に追加インストールなしでC# Add-Typeの原型GarageCudaTestを使用．

~~~text
Target: NVIDIA RTX A2000 12GB
PCI Bus: 06:00.0
Transfer test started.
Cycles: 538
Seconds: 10.01
Total transferred MiB: 34432
PASS: All data matched
~~~

32MiB HtoD＋32MiB DtoHを538往復，総往復33.625GiB，実効3.36GiB/s（CPU全バイト比較・API等込み）．

![A2000 GPU監視グラフ](measurements/A2000_GCTT_20270102.svg)

[監視CSV（全39サンプル）](measurements/A2000_GCTT_20270102.csv)．nvidia-smi -i 1 の1秒間隔出力を使用者提示から転記．絶対時刻なし，サンプル番号付加，単位は列名に記載．Gen1 x4待機12点，Gen4 x4 12点（負荷解除直後2点を含む），Gen1 x4復帰15点．最終負荷前28.34℃/3.87W/0%/9MiB，観測最大33.28℃/33.75W/62%/128MiB（同時点とは限らない），最終30.03℃/3.90W/0%/9MiB．

A2000指定・CUDAコンテキスト・メモリ確保・往復転送データ一致・ライザー経由Gen4 x4通信・省電力復帰を確認．初期受入合格（試験範囲限定）．演算カーネル・最大負荷・全VRAM・長時間・同時負荷・夏季・Normal復帰未確認．

[GCTT Ver.1.0](../Tools/GCTT.html)として原型を汎用化し，インベントリ・監視・CSV保存スクリプトとともに配布．配布版は未再試験．

## 2027-01-02夜｜デュアルGPUのアイドル基準値（GPU-Z）

使用者が2027-01-02 21:14 JST頃に提示したGPU-Z 2.72.0 Sensors画面2枚から転記．提示時刻であり撮影時刻は未確認．写真にはGPU名称欄が写っていないため，先行受入記録・TDP比・8-pin補助電源表示との整合から，1枚目をRTX A2000 12GB（70W），2枚目をRTX A4500 20GB（200W）と同定した（推定）．両画面でGPU負荷0%・PerfCap Reason Idleを確認．

| センサー | A4500（2枚目） | A2000（1枚目） |
|---|---:|---:|
| GPU Clock | 210.0 MHz | 210.0 MHz |
| Memory Clock | 101.3 MHz | 101.3 MHz |
| GPU Temperature | 28.3 ℃ | 27.6 ℃ |
| Hot Spot | 31.3 ℃ | 33.7 ℃ |
| Memory Temperature | 30.0 ℃ | 28.0 ℃ |
| Fan Speed | 30% | 30% |
| Fan Speed (RPM) | 1200 RPM | 3002 RPM |
| Memory Used | 1049 MB | 187 MB |
| PCIe TX / RX | 0.00 / 0.00 GB/s | 0.00 / 0.00 GB/s |
| GPU Load | 0% | 0% |
| Memory Controller Load | 3% | 0% |
| Video Engine Load | 0% | 0% |
| Bus Interface Load | 0% | 0% |
| Board Power Draw | 14.8 W | 3.9 W |
| GPU Chip Power Draw | 0.0 W | 1.3 W |
| PWR_SRC Power Draw | 14.8 W | 2.5 W |
| PWR_SRC Voltage | 15.0 V | 19.9 V |
| PCIe Slot Power | 3.3 W | 2.9 W |
| PCIe Slot Voltage | 12.3 V | 12.1 V |
| 8-Pin #1 Power | 11.4 W | 表示なし |
| 8-Pin #1 Voltage | 12.3 V | 表示なし |
| Power Consumption | 7.4% TDP | 5.5% TDP |
| PerfCap Reason | Idle | Idle |
| GPU Voltage | 0.6810 V | 0.6680 V |
| CPU Temperature | 33.0 ℃ | 36.0 ℃ |
| System Memory Used | 7819 MB | 7829 MB |

### 評価・運用判断

- 両GPUともコア・VRAM温度は31℃未満，Hot Spotは34℃未満．表示されたグラフの範囲では温度・クロック・回転数は概ね安定し，アイドル基準値として良好．
- Board Power Drawの表示値の合算は18.7W（公称合計270Wの約6.9%）．2画面は厳密な同時測定と確認できていないため参考合算値であり，PC全体の実消費電力ではない．32GBは2GPUの物理VRAM容量合計であり単一の連続メモリ空間を意味しない．
- A2000の3.9Wは先行GCTT試験の最終3.90Wと整合する．GPU-Zとnvidia-smiのVRAM使用量は計測定義・時点が異なるため直接比較しない．
- 同じ30%制御でもA2000は3002RPM，A4500は1200RPM．回転数だけで異常や騒音量を断定せず，静音性の比較項目とする．
- PWR_SRC Voltageの定義・GPU Chip Power Draw等のセンサー精度は未確認．表示値をそのまま保存し，物理電源の異常と解釈しない．PCIe Slot VoltageおよびA4500の8-pin表示は12V系の公称値に近い．
- アイドル時の結果のみから追加ケースファンの要否・最大負荷冷却能力を確定しない．現段階では追加ファンの必要性を示す観測はない．負荷時温度と騒音を踏まえ判断する．

未確認：撮影時の室温・側板状態・アイドル継続時間・厳密な同時性・実騒音・両GPU同時高負荷・長時間負荷・夏季運用．画像だけでは恒久固定や熱平衡到達も確定しない．既往のNormal冬季負荷試験およびA2000 CUDA転送試験とは別の測定として扱う．

証跡：使用者提示写真 IMG_2211(1).jpeg，IMG_2212.jpeg（チャット内原本）．公開版は数値のみ転記し，背景の私的画面を含む写真原本は転載しない．

## 2027-01-02夜｜A2000固定・採用決定

2027-01-02夜，使用者がRTX A2000の固定完了とアイドル状態の安定性確認を報告し，現状のまま継続設置することを決定．Turboを現行採用構成とする．固定方法の詳細・固定強度の定量評価・絶縁／移動耐性・両GPU同時高負荷・長時間負荷・夏季冷却は未確認．

仮装着・固定未確認の記述は先行試験時点の履歴．[支持構造の検討と実績](TurboMountPlan.html) ／ [SBK-03](../Tools/SBK-03.html)．
