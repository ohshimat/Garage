---
layout: default
title: "FIAT4500 — RTX A4500受入検査"
---

# FIAT4500 — RTX A4500受入検査

Version 1.0｜2027-01-01夜〜01-02未明（JST）｜元旦整備の締め，1月2日朝再開

## 1. 物理実装・認識復旧

RTX A4500を再装着．スリム映像ケーブルが筐体開口部に干渉せず挿入でき，クリック感あり（使用者報告）．GPU側はDP形状を写真で確認．ケーブル型番・モニター側端子は未照合．筐体加工なし．補助電源はPCI-E表記のコネクタ接続写真を確認．

初回電源投入：ファン回転，MB診断LED消灯，A4500映像なし．マザーボード側DPでは映像・Windows起動正常．デバイスマネージャーのディスプレイアダプターはIntel UHD Graphics 770のみ．GPU-ZはTOOLS-01に未配備だったためWindows標準機能で診断．

使用者がPCIe装着をやり直し，ロックが掛かったことを確認．その後A4500からの映像出力，WindowsのNVIDIA RTX A4500認識，「このデバイスは正常に動作しています」を確認（使用者報告）．挿入不足が有力な原因だが独立した原因検証はしていない．CMOSクリア・OS設定変更を実施したとの報告なし．MousePro27の起動障害は別問題として扱う．

再利用GPUの保守知見：無通電・AC切離しで作業し，PCIeスロットの完全挿入とラッチ，ブラケット固定，補助電源ロック，配線・ファン干渉を確認する．ファン回転だけではGPU認識を判定しない．内蔵GPUによる映像確認，OSのデバイス認識，物理再点検を順に行う．原因未確定のままOS変更やCMOSクリアを先行させない．

## 2. ドライバー更新

| 項目 | 更新前 | 更新後 |
|---|---|---|
| NVIDIA版 | 472.47 | 621.47 |
| Windows版 | 30.0.14.7247 | 32.0.16.2147 |
| ドライバー日付 | 2021-10-26 | 2026-11-28 |
| 提供元 | NVIDIA | NVIDIA |
| 署名 | Microsoft Windows Hardware Compatibility Publisher | 同左／GPU-Z WHQL |
| 配布パッケージ | 旧版 | RTX Enterprise Production Branch R620 U4，DCH Win11 64 |

公式ダウンロード画面：2026-12-01リリース，815.4MB，製品ブランチ・WHQL．日付はドライバー日付と配布日を区別する．[NVIDIA公式ドライバー検索](https://www.nvidia.com/ja-jp/drivers/)．更新完了を使用者報告，デバイスマネージャーとGPU-Zの双方で版を照合．更新後の簡易描画確認済み．インストーラーの保全先・ハッシュ，実際に選択したインストールオプション，再起動の明示報告は未確認．

## 3. GPU-Z 2.72.0 個体情報

| 項目 | 表示値 |
|---|---|
| GPU | NVIDIA RTX A4500，GA102 A1 |
| Technology／Die Size／Transistors | 8nm／628mm²／28000M |
| Release Date | 2021-11-23（製品表示，個体の入手日ではない） |
| VBIOS／UEFI | 94.02.88.00.01／チェックあり |
| Subvendor／Device ID | NVIDIA／10DE 2232 - 10DE 163C |
| ROPs/TMUs／Shaders | 80/224／7168 Unified |
| DirectX | 12 (12_2) |
| Pixel／Texture Fillrate | 132.0 GPixel/s／369.6 GTexel/s |
| VRAM | 20480MB，Samsung GDDR6 |
| Bus Width／Bandwidth | 320bit／640.0GB/s（仕様表示，実測ではない） |
| GPU／Memory／Boost Clock | 1050／2000／1650MHz（既定値同じ） |
| SLI／Resizable BAR | Disabled／Enabled |
| Computing | OpenCL，CUDA，DirectCompute，DirectML チェックあり |
| Technologies | Vulkan，Ray Tracing，OpenGL 4.6 チェックあり，PhysXなし |

各API・CUDAの実行確認やVRAM全域検査とは区別する．

## 4. PCIeリンク

GPU-Z低負荷表示：PCIe x16 4.0 @ x16 1.1．Render Test中：PCIe x16 4.0 @ x16 4.0．全16レーン・Gen4リンクへの遷移と簡易描画を確認．実効最大転送帯域，エラー率，長時間安定性は未測定．

## 5. 初期センサー測定

GPU-Z Sensors，NVIDIA 621.47．アイドル値はRender Test終了後の一時点．開放負荷値は側板開放と使用者明示．アイドル側の側板状態・室温・測定時間は未確認．

| 項目 | アイドル | Render Test・側板開 |
|---|---:|---:|
| GPU Clock (MHz) | 210.0 | 1860.0 |
| Memory Clock (MHz) | 101.3 | 2000.2 |
| GPU Temperature (℃) | 31.8 | 61.5 |
| Hot Spot (℃) | 34.7 | 66.3 |
| Memory Temperature (℃) | 34.0 | 64.0 |
| Fan Speed (%) | 30 | 30 |
| Fan Speed (RPM) | 1200 | 1199 |
| Memory Used (MB) | 611 | 639 |
| PCIe TX (GB/s) | 0.00 | 1.36 |
| PCIe RX (GB/s) | 0.00 | 3.76 |
| GPU Load (%) | 0 | 42 |
| Memory Controller Load (%) | 33 | 16 |
| Video Engine Load (%) | 0 | 0 |
| Bus Interface Load (%) | 0 | 16 |
| Board Power Draw (W) | 9.7 | 159.4 |
| GPU Chip Power Draw (W) | — | 72.6 |
| PWR_SRC Power Draw (W) | — | 50.6 |
| PWR_SRC Voltage (V) | — | 14.8 |
| PCIe Slot Power (W) | — | 22.8 |
| PCIe Slot Voltage (V) | — | 12.2 |
| 8-Pin #1 Power (W) | — | 136.7 |
| 8-Pin #1 Voltage (V) | — | 12.2 |
| Power Consumption (% TDP) | — | 79.7 |
| PerfCap Reason | — | VRel, VOp |
| GPU Voltage (V) | — | 1.0810 |
| CPU Temperature (℃) | — | 40.0 |
| System Memory Used (MB) | — | 7747 |

Hot SpotとGPU温度の差は2.9／4.8℃．ボード電力159.4W，スロット＋8ピンの表示合計159.5W（丸め等の差を含む）．PWR_SRCの定義・換算は未確認，14.8VをPSUの12V出力値と同一視しない．電圧はGPU-Zの報告値であり計器による独立測定ではない．負荷時温度グラフは上昇傾向，熱平衡未確認．この時点の基本動作は良好と評価するが，最大負荷，温度上限，長時間冷却能力，GPU・電源の総合安定性を保証しない．

## 6. 元旦整備の締めと1月2日朝の再開

**標準構成（A4500単独・64GB・公称内蔵30.512TB）の主要部品の実装と基本動作確認まで完了．研究環境の完成・全負荷受入完了とは区別する．**

- [x] A4500物理装着・ロック・補助電源・映像
- [x] Windows認識，更新前正常動作，621.47更新・版照合
- [x] VRAM容量，Resizable BAR，負荷時Gen4 x16，簡易描画
- [x] アイドルおよび側板開放の瞬時温度・電力測定
- [ ] 正常終了・AC切離し後に側板を閉じ，通常起動・映像・デバイス状態を確認
- [ ] 同条件に近づけたRender Testで側板閉鎖時の比較（室温・開始温度・負荷時間・センサー値を記録，可能ならログ取得）
- [ ] 必要な段階的負荷・冷却・安定性試験．CUDA等は研究環境構築段階で実行確認
- [ ] 次期SBK-03の媒体・旧NFC参照先を照合し，装備保全点Backup03の作成・Verify（ユーザーの保全方針に従う）
- [ ] TOOLS原本のG:への検証付き移行・E:保全・USB配備差分確認（利用許諾を維持）
- [ ] Turboの無通電支持検証と導入判断は別工程（A2000未搭載・未通電）

1月2日朝から続行する使用者方針．この順序は再開用提案であり，実施完了の記録ではない．元旦の最終状態で側板開放Render Testを実施したことまで確認し，終了・シャットダウンは未報告．

関連：[FIAT4500整備手帳](MaintenanceLog.html) ／ [I/O装備受入検査](IOAcceptance.html) ／ [Turbo支持構造検討](TurboMountPlan.html) ／ [TOOLS-01](../Tools/TOOLS-01.html) ／ [三媒体相互保全計画](../Documents/MutualBackupPlan.html)．

証跡：チャット提示のGPU装着・補助電源写真，デバイスマネージャー画面，GPU-Z Graphics Card／Sensors／Render Testの各画面と使用者報告．今回は測定値を転記し，写真原本・シリアル等は公開登録しない．
