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
