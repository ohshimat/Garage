---
layout: default
title: "FIAT4500 — RTX A4500受入検査"
---

# FIAT4500 — RTX A4500受入検査

Version 1.1｜2027-01-02（JST）｜Normal冬季簡易負荷・復帰試験を追記．第1〜6節は元旦〜2日未明の履歴，第7節が最新結果．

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
- [x] SBK-03にNormal装備保全点を作成・対応領域Verify（2027-01-02，p2は非対応）
- [ ] 旧NFC参照先の照合・実復元
- [ ] TOOLS原本のG:への検証付き移行・E:保全・USB配備差分確認（利用許諾を維持）
- [ ] Turboの無通電支持検証と導入判断は別工程（A2000未搭載・未通電）

1月2日朝から続行する使用者方針．この順序は再開用提案であり，実施完了の記録ではない．元旦の最終状態で側板開放Render Testを実施したことまで確認し，終了・シャットダウンは未報告．

関連：[FIAT4500整備手帳](MaintenanceLog.html) ／ [I/O装備受入検査](IOAcceptance.html) ／ [Turbo支持構造検討](TurboMountPlan.html) ／ [TOOLS-01](../Tools/TOOLS-01.html) ／ [三媒体相互保全計画](../Documents/MutualBackupPlan.html)．

証跡：チャット提示のGPU装着・補助電源写真，デバイスマネージャー画面，GPU-Z Graphics Card／Sensors／Render Testの各画面と使用者報告．今回は測定値を転記し，写真原本・シリアル等は公開登録しない．

## 7. 2027-01-02｜FIAT4500 Normal 冬季冷却・復帰試験

### 7.1 呼称・試験条件

使用者の提案により，従来のStandard／標準構成の呼称を **FIAT4500 Normal**（A4500単独，64GB，内蔵公称30.512TB）とし，A2000 12GB追加構成を **FIAT4500 Turbo** とする．過去の記録のStandard表記は当時の呼称として維持する．Turboは未実装．ルパンのFIATに加え，追加装備の可能性をマッドマックスのインターセプターにも重ねる使用者の着想．

側板装着状態で再開．GPU付近の広いハニカム通気孔と四隅の固定穴を現物写真で確認．外付け追加ファンの可能性があるが，サイズ・固定強度・給電・ガード・吸排気方向・効果は未検証．今回は追加ファンなし．冬季の周辺温度は約22℃（使用者報告，測定位置・測定器・時間変動不明）．前夜の側板開放測定と比較するが，負荷電力・測定時間・室温が完全には揃っていない．

GPU-Z 2.72.0 Render Test，NVIDIA 621.47（前夜確認版）．20分程度を予定．使用者報告では約15分で負荷時温度が平衡に近づいた．終了直前までの総負荷時間は未確認．終了約5分後と，さらに後のアイドルほぼ平衡時を測定．後者の経過時間は未確認．画面のLog to fileは未チェックであり，連続CSVログの取得は確認されていない．以下は画面表示の瞬時値を転記した測定点である．

### 7.2 全測定値

| 項目 | 閉・途中1 | 閉・途中2 | 閉・終了直前 | 終了約5分 | アイドルほぼ平衡 |
|---|---:|---:|---:|---:|---:|
| GPU Clock (MHz) | 1845 | 1575 | 1830 | 210 | 210 |
| Memory Clock (MHz) | 2000.2 | 2000.2 | 2000.2 | 101.3 | 101.3 |
| GPU Temperature (℃) | 69.2 | 66.5 | 70.4 | 32.5 | 30.1 |
| Hot Spot (℃) | 74.3 | 70.5 | 76.2 | 35.5 | 33 |
| Memory Temperature (℃) | 76 | 74 | 76 | 34 | 30 |
| Fan Speed (%) | 39 | 40 | 41 | 30 | 30 |
| Fan Speed (RPM) | 1530 | 1565 | 1582 | 1200 | 1200 |
| Memory Used (MB) | 814 | 814 | 813 | 801 | 801 |
| PCIe TX (GB/s) | 2.28 | 1.02 | 1.34 | 0 | 0 |
| PCIe RX (GB/s) | 6.29 | 2.83 | 3.7 | 0 | 0 |
| GPU Load (%) | 39 | 38 | 43 | 0 | 0 |
| Memory Controller Load (%) | 21 | 8 | 13 | 3 | 3 |
| Video Engine Load (%) | 0 | 0 | 0 | 0 | 0 |
| Bus Interface Load (%) | 21 | 5 | 12 | 0 | 0 |
| Board Power Draw (W) | 162.3 | 109.9 | 173 | 10.3 | 10.4 |
| GPU Chip Power Draw (W) | 72.5 | 48.6 | 72.4 | 0 | 0 |
| PWR_SRC Power Draw (W) | 53.7 | 24.8 | 64.5 | 10.3 | 10.4 |
| PWR_SRC Voltage (V) | 16 | 7.6 | 19.6 | 18.4 | 18.5 |
| PCIe Slot Power (W) | 23.1 | 18.9 | 24.2 | 2.8 | 2.8 |
| PCIe Slot Voltage (V) | 12.2 | 12.2 | 12.2 | 12.3 | 12.3 |
| 8-Pin #1 Power (W) | 139.3 | 91 | 148.8 | 7.5 | 7.6 |
| 8-Pin #1 Voltage (V) | 12.2 | 12.2 | 12.2 | 12.3 | 12.3 |
| Power Consumption (% TDP) | 81.2 | 54.9 | 86.5 | 5.2 | 5.2 |
| PerfCap Reason | VRel / VOp | Idle | VRel | Idle | Idle |
| GPU Voltage (V) | 1.081 | 0.875 | 1.075 | 0.675 | 0.675 |
| CPU Temperature (℃) | 50 | 47 | 48 | 37 | 34 |
| System Memory Used (MB) | 6172 | 6145 | 6287 | 6124 | 6147 |

最終アイドル時GPU Load欄は写真上「@ 0」と見えるため0として転記し，PerfCap Idle・他センサーと併せて低負荷状態と評価する．PWR_SRC Voltage／Power Drawの定義は未確認であり，PCIe 12V入力の測定値とは同一視しない．GPU Chip Power 0.0Wもセンサー表示のまま記録し，物理的ゼロ電力とは断定しない．電源値はGPU-Z表示であり独立計測ではない．

[測定データCSV（画面転記・側板開放負荷1点と閉鎖5点）](measurements/A4500_Winter_20270102.csv)．最大・平均値や連続センサーログではない．

### 7.3 開放・閉鎖の比較

![側板開放と閉鎖の温度比較](measurements/A4500_Winter_PanelComparison.svg)

| 指標 | 開放負荷 | 閉鎖終了直前 | 差（閉−開） |
|---|---:|---:|---:|
| GPU温度 | 61.5℃ | 70.4℃ | +8.9℃ |
| Hot Spot | 66.3℃ | 76.2℃ | +9.9℃ |
| VRAM温度 | 64.0℃ | 76.0℃ | +12.0℃ |
| CPU温度 | 40.0℃ | 48.0℃ | +8.0℃ |
| ファン | 30% / 1199RPM | 41% / 1582RPM | +11ポイント / +383RPM |
| GPU Clock | 1860MHz | 1830MHz | −30MHz |
| Board Power | 159.4W | 173.0W | +13.6W |

閉鎖時の負荷は86.5% TDP表示，GPU Load43%，VRAM使用813MB．全VRAM・最大負荷試験ではない．PerfCap Reason VRel（撮影時点では温度制限表示なし）．負荷時にファンが自動上昇した．温度差を側板の影響のみに帰属させない．瞬時クロック差を演算性能差と同一視しない．

### 7.4 負荷解除後の復帰

![側板閉鎖時の負荷・冷却・アイドル復帰](measurements/A4500_Winter_Recovery.svg)

図の横軸は観測順序（等間隔カテゴリ）であり，実経過時間の連続軸ではない．負荷終了約5分後にはGPU32.5℃，Hot Spot35.5℃，VRAM34.0℃，CPU37℃，ファン30%／1200RPM，ボード10.3W．最終ほぼ平衡時はGPU30.1℃，Hot Spot33.0℃，VRAM30.0℃，CPU34℃，ファン30%／1200RPM，ボード10.4W．終了直前からそれぞれ40.3℃，43.2℃，46.0℃，14.0℃低下．周辺約22℃との差はGPU+8.1℃，Hot Spot+11.0℃，VRAM+8.0℃，CPU+12.0℃（参考値）．GPU Clock210MHz，Memory Clock101.3MHz，PerfCap Idleへ復帰．

### 7.5 判定・今後の課題

**Normalの基本受入検査：合格（今回の冬季簡易負荷・復帰試験の範囲）．** 追加冷却ファンは現時点では見送りを提案．必要な装備を活動経験に応じ追加する方針．最大負荷・長時間安定性，夏季，CUDA・実研究負荷，VRAM全域，Turboの複合負荷は別途検証する．夏季試験は使用者が必要性を明示．同一負荷・計測時間・開始温度・吸気側温度・ファン条件を記録し，絶対温度と周辺温度差を比較する．外付けファン装着は必要性と安全性を検証後に判断．

次の保全点として予定したSBK-03へのNormal装備完了版は2027-01-02に作成・対応領域Verify完了（下記）．TOOLS移行も引き続き完了確認が必要．

証跡：側板写真IMG_2182.jpeg，GPU-Z画面IMG_2183.jpeg，IMG_900F3094-E5FF-4EE4-9E1F-6BA9CEF1B9AB.jpeg，IMG_16DA46AF-1433-4C5A-BD71-8D8603163E8F.jpeg，IMG_986572BB-F486-4E89-A26A-7FD13358102E.jpeg，IMG_C017D482-2681-4884-9F4A-79B389AF0A40.jpeg，使用者報告．図は転記値から作成したSVG．元写真本体・連続ログは公開登録していない．

## 2027-01-02｜Normal保全点の確立（記録補完）

[SBK-03](../Tools/SBK-03.html)に `FIAT4500_Backup03Normal_20270102` を作成し，後続のTurbo導入前の保全点とした．NormalのVerify所要時間は8.1分，p1・p3・p4成功，p2はraw dd形式でVerify非対応の警告（2027-01-02の先行チャット記録から回収）．対応領域の検証成功であり全領域のVerify成功・実復元を意味しない． 同一媒体に後続の `FIAT4500_Backup03Turbo_20270102` も作成・Verify完了．相互複製・実復元未確認．
