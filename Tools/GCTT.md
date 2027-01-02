---
layout: default
title: "GCTT — Garage CUDA Transfer Test"
permalink: /Tools/GCTT.html
---

# GCTT — Garage CUDA Transfer Test

Version 1.0｜2027-01-02｜Garage独自GPU受入検査ツール．FIAT4500 Turboで原型を実証し，汎用スクリプト化・監視スクリプト化した．**原型の実機検証済みと配布版の再検証待ちを区別する．**

## 配布ファイル

配置先はTOOLSマスターおよびTOOLS-01の `Hardware/GCTT/1.0/`（使用者が追加配備を指定，実媒体コピーは未確認）．

| ファイル | 用途 |
|---|---|
| [GPU-Inventory.ps1](https://raw.githubusercontent.com/ohshimat/Garage/main/Tools/software/Hardware/GCTT/1.0/GPU-Inventory.ps1) | GPU認識・ドライバー・PCIe一覧 |
| [GPU-Monitor.ps1](https://raw.githubusercontent.com/ohshimat/Garage/main/Tools/software/Hardware/GCTT/1.0/GPU-Monitor.ps1) | 個別または全GPU監視，画面と任意のCSV保存 |
| [GCTT.ps1](https://raw.githubusercontent.com/ohshimat/Garage/main/Tools/software/Hardware/GCTT/1.0/GCTT.ps1) | PCIバスIDとGPU名照合後，CUDA往復転送・全バイト照合 |

[GitHubソースフォルダ](https://github.com/ohshimat/Garage/tree/main/Tools/software/Hardware/GCTT/1.0)．Windows x64 PowerShellと既存のNVIDIAドライバーを使用し，Python・CUDA Toolkit・PyTorch不要．第三者製GPU-Z本体は同梱しない．通常は管理者不要．Windowsの実行ポリシーや組織の制限に従い，ソースとハッシュを確認して実行する．恒久的な実行ポリシー変更を行わない．

## 使用方法

対象機の安定起動・安全な固定・絶縁・冷却を確認し，作業中データを保全する．フォルダをPowerShellで開く．

~~~powershell
.\GPU-Inventory.ps1
~~~

別ウィンドウで監視を開始（FIAT4500の実測PCIバスIDを例示）．出力CSVは新規ファイルのみ指定し，既存ログを上書きしない．保存先の親フォルダはあらかじめ作る．省略時は画面のみ．GpuId省略で全GPU．Ctrl+Cで監視終了．

~~~powershell
.\GPU-Monitor.ps1 -GpuId '00000000:06:00.0' -CsvPath '.\A2000-monitor.csv'
~~~

さらに別ウィンドウで転送試験を行う．バスIDは現機体の一覧と照合し，GPU名は完全一致で指定する．GPU番号は再起動等で変わり得る．

~~~powershell
.\GCTT.ps1 -BusId '0000:06:00.0' -ExpectedName 'NVIDIA RTX A2000 12GB'
~~~

32MiBをホスト→GPU→ホストへ同期転送し，全バイト比較する．約10秒の反復（同期APIや終了処理により超過し得る）．不一致・APIエラーは失敗，正常な反復と解放後にPASS表示．ホスト側のGC固定はCUDA pinned host allocationとは異なる．総転送MiBは往復合算であり，CPU照合・API時間を含む処理速度はPCIe最大帯域ではない．CUDA演算カーネル，全VRAM検査，最大負荷・長時間安定性を保証しない．異常音・温度上昇・表示異常・電源不安定時は中止し，必要なら安全に終了する．

配布版は原型の32MiB・約10秒・全バイト比較を維持し，対象名・バスIDの引数化，完全一致照合，解放エラー確認を追加した．監視版は実証済みnvidia-smiコマンドを元にタイムスタンプ・GPU識別・CSV保存を追加した．**いずれも配布ファイル自体のWindows実行は未確認**．USB配備後，短時間の再試験で確認する．

## 実証記録

[FIAT4500 Turbo初回CUDA転送試験](../FIAT4500/GCTTPilot.html)．原型538往復，10.01秒，34432MiB，データ完全一致，Gen4 x4移行とGen1 x4復帰．

## 公式API資料

- [NVIDIA CUDA Driver API](https://docs.nvidia.com/cuda/cuda-driver-api/)
- [NVIDIA System Management Interface](https://docs.nvidia.com/deploy/nvidia-smi/)

関連：[GPU受入検査SOP](../Documents/GPUAcceptanceSOP.html) ／ [TOOLS-01](TOOLS-01.html)．

## TOOLS-01への差分配備

完全配備パッケージをマスターに展開し，フォルダ内の `Usage.url` で本ページを参照する．マスター直下の [TOOLS-01更新スクリプト](Tools01Update.html) を使用する．原型と配布版の検証区分は維持する．
