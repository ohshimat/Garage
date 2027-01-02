---
layout: default
title: "Garage"
---

# Garage

Research Infrastructure & Maintenance Archive

**構造は，できる限り維持する．機能は，活動に応じて柔軟に適応させる．**

## Current focus — 2027-01-02

Garageは，既存資産を再構成し，異なるハードウェア・OSを活かす研究基盤である．動態保存は独立した活動として扱い，機能の継承と復旧可能性を重視する．

| 活動 | 現在の方針・状態 |
|---|---|
| [FIAT4500計画](FIAT4500/) | 64GB初期受入試験合格，SATAデバイス5台の設置と初期動作検証完了（HDD4台SMART正常・Blu-ray読取り成功）．D:を最新システムバックアップ保存先に決定．[03D作成・Verify成功](Tools/SBK-02.html)（2027-01-01，ディスク増設完了版）．M2_2 512GB PITの基本受入完了，公称30.512TB（長時間運用未検証）．STW-3125多機能パネル・背面USB-C装着・主要I/O検査完了，暫定採用．A4500再装着・認識・映像・621.47・Gen4 x16・簡易描画確認済み．Normal冬季側板閉鎖の簡易負荷・復帰合格．Turbo初期CUDA転送・アイドル測定済み，[SBK-03 Normal／Turbo保全](Tools/SBK-03.html)2件作成，Normal対応領域Verify成功（p2非対応）・Turbo Verify完了．長時間最大負荷・夏季・同時高負荷未検証． |
| [再利用SSD導入標準手順書（PIT）](Documents/ReusedSSD_DeploymentSOP.html) | 2027-01-01：P: PIT認識，SMART 95%，簡易性能測定・主要旧データ確認・再点検完了．初期化後読込み3201.35／書込み1664.16 MB/s（SEQ1M Q8T1）．全ベーシックデータパーティション化・正常再起動確認済み．SOP Ver.1.1へ実績追記済み．長時間負荷・個別操作証跡は未確認． |
| [三媒体相互保全計画](Documents/MutualBackupPlan.html) | Ver.0.2（2027-01-02）．正本8件：SBK-02の03A〜03DとSBK-03のNormal／Turboを含む．配置表・SVG更新，相互複製未実施． |
| [FIAT4500 I/O装備受入検査](FIAT4500/IOAcceptance.html) | USB-A3口・増設背面C高速，前面C低速，SD/TF動作確認．BENCH-01／02採用．残る端子・同時帯域未検証． |
| [FIAT4500 Normal 冬季冷却試験・グラフ](FIAT4500/A4500Acceptance.html) | 1月2日，側板閉鎖・約22℃・追加ファンなし．負荷終了直前GPU70.4℃／VRAM76℃／173W，最終アイドル30.1℃／10.4W．基本受入合格．後続の[SBK-03 Normal／Turbo保全](Tools/SBK-03.html)2件作成．TOOLS移行未確認． |
| [Turbo支持構造検討](FIAT4500/TurboMountPlan.html) | A2000両端2穴・M2ネジ・二段ワッシャー案．無加工・復帰可能な支持を検討，未実装． |
| [MousePro27復旧診断](MousePro27/) | CPUファン回転，映像・ディスクアクセス・UEFI表示なし．非破壊診断で改善なし．A4500はFIAT4500に維持し，独立診断を2027年へ継続． |
| [RAM・GPUの構成計画](FIAT4500/Configuration.html) | 64GB初期検証済み．30cmライザー先行接続，A2000搭載・96GB試験は未検証． |
| [異種研究機ネットワーク](Documents/ResearchProgress.html) | OS・GPUの相違を吸収する連携機構を構想．統合検証は未実施． |
| [Thunderbolt動態保存](Preservation/Thunderbolt/) | 保存対象3機体を棚卸し．3号機の保守資産3台と3号機改のPlan A／Plan Bを整理． |
| [設計・運用原則](Documents/DesignPrinciples.html) | 資産活用，異質性への適応，段階的検証，動態保存の実践を整理． |

## 研究構想との接続（2026-12-31）

[FIAT4500 機能分担アーキテクチャ](FIAT4500/ResourceArchitecture.html) — 多層ストレージとCPU・GPUの役割分けを[AI-MR_Bibleの二重AI構想](https://ohshimat.github.io/AI-MR_Bible/Sandbox/Architecture/DualAIArchitecture.html)と相互参照する．M2_2 512GB認識済み，A2000 12GB採用確定，実運用・Turboは未検証．

### 活動適応型資源割当 — 比較実験計画（Ver.0.1）

同一サンドボックスの論理構造を維持し，CPU・GPUの演算割当とモデル・一時データの配置を変更して比較する．演算4構成×記憶4構成＝最大16条件の候補．性能・応答性・相互干渉・安定性・書込み量・復帰性を評価する計画（未実施）．

- [FIAT4500 実機試験計画](FIAT4500/ResourceAllocationTestPlan.html) — 受入・計測・安全・再現性
- [AI-MR_Bible 研究実験計画](https://ohshimat.github.io/AI-MR_Bible/Engineering/Experiments/ActivityAdaptiveResourceAllocation.html) — 仮説・比較条件・評価・分析

## Machines

- [FIAT4500](FIAT4500/) — 主力研究機（構築中）
- [MousePro27](MousePro27/) — 旧主力研究機（起動障害・復旧診断中）
- [HACHIROKU](HACHIROKU/) — 旧世代研究機
- [RX7](RX7/) — 独立GPU研究機（構築予定）
- [TOMCAT](TOMCAT/) — ワークステーション

## Research environments

- [XV-Arena](XV-Arena/) — 共通空間モデル・コンテンツ設計方針

## Shared assets

- [Tools](Tools/) — 共通整備資産
- [PIT KIT-01](Tools/PIT-KIT-01.html) — RESC・TOOLS・BENCHの小型整備メディア携行キット（NFC参照先）
- [Rescue Kit](Tools/RescueKit.html) — 共通レスキューキットの準備台帳
- [RESC-01](Tools/RESC-01.html) — NFC付き32GBレスキューUSB
- [SBK-00](Tools/SBK-00.html) — FIAT4500の初期設定前システム保全媒体
- [SBK-01](Tools/SBK-01.html) — FIAT4500の初期設定後システム保全媒体
- [SBK-02](Tools/SBK-02.html) — 03A〜03D，ディスク増設完了版03D作成・Verify成功
- [SBK-03](Tools/SBK-03.html) — FIAT4500 Normal／Turboの2件作成（2027-01-02），Normal対応領域Verify成功・p2非対応，Turbo Verify完了
- [三媒体相互保全計画](Documents/MutualBackupPlan.html) — 採用済みの配置計画
- [Recovery Media（保全世代一覧）](Tools/RecoveryMedia.html)
- [TOOLS-01](Tools/TOOLS-01.html) — FIAT4500専用の64GB保守ソフトウェア用USB
- [BENCH-01](Tools/BENCH-01.html) — USB-A/C性能比較基準SSD
- [BENCH-02](Tools/BENCH-02.html) — SD/TF性能比較基準microSD
- [I/O検査標準手順](Documents/IOBenchmarkSOP.html)
- [FIAT4500 保守ツール利用ガイド](Tools/FIAT4500_Tools_Use_Guide.html) — 目的別の利用条件と配備状況
- [Preservation](Preservation/) — 動態保存
- [Documents](Documents/) — 標準手順・設計原則・技術文書
- [README（手順総覧・共同作業の再開）](https://github.com/ohshimat/Garage/blob/main/README.md)

更新日：2027-01-02

- [GCTT — Garage GPU受入検査ツール](Tools/GCTT.html) ／ [A2000実証結果・監視グラフ](FIAT4500/GCTTPilot.html)

2027-01-02夜：FIAT4500はA2000固定・アイドル安定性確認を経て，Turboを現行採用構成とする（使用者決定）．[実機検証](FIAT4500/GCTTPilot.html) ／ [SBK-03](Tools/SBK-03.html)．同時高負荷・夏季未検証．
