---
layout: default
title: "FIAT4500"
---

# FIAT4500

個人で維持・整備可能な自己完結型研究機．物理的な機動力と演算能力の両立を目指す．

**新しいフレームに，既存の余剰パーツを最大限に活かす．**

既存RTX A4500・DDR4・ストレージを活用し，必要な機能に対して投資する．Windows 11 Homeは，OSの相違を吸収できる研究機ネットワークを検討するための意図的な選択である．

- [車のパンフレット風カタログ・編集用PowerPoint（5枚）](Catalogue.html)
- [INTERCEPTOR EDITION — 映画ポスター・原本保全](Interceptor.html)
- [ビジュアルマニュアル・映画チラシ風資料・編集用PowerPoint](VisualManual.html)
- [仕様](Specification.html)
- [構成](Configuration.html)
- [整備手帳（公開用）](MaintenanceLog.html)
- [システム保全世代一覧](../Tools/RecoveryMedia.html) ／ [SBK-02（段階別実績，旧SBK-03）](../Tools/SBK-02.html) ／ [SBK-03（Normal／Turbo保全）](../Tools/SBK-03.html)
- [三媒体相互保全計画](../Documents/MutualBackupPlan.html) — 設備セットアップ完了までの保全計画（採用済み）
- [再利用SSD導入標準手順書 — PITの構築](../Documents/ReusedSSD_DeploymentSOP.html) — Ver.1.1，基本受入完了実績と安全な再構成手順
- [A4500受入検査・Normal冬季冷却試験](A4500Acceptance.html) — 物理復旧・621.47・Gen4 x16・全測定値・比較グラフ
- [I/O装備受入検査](IOAcceptance.html) — STW-3125・背面C・BENCH測定値・暫定採用
- [Turbo支持構造検討](TurboMountPlan.html) — A2000固定・継続設置決定，具体的支持構造は未照合
- [研究環境構築前のデータ整理・保全計画](DataPreparationPlan.html) — DOCK優先，データ保全への主作業移行（実作業未確認）
- [機能分担アーキテクチャ](ResourceArchitecture.html) — 多層ストレージ・二重AIの物理実装構想
- [活動適応型資源割当の実機試験計画](ResourceAllocationTestPlan.html) — 比較実験・計測・再現性（未実施）

2026-12-29時点の履歴：ベース機受入済み．Rescuezilla外部起動・[Backup 00（SBK-00）](../Tools/SBK-00.html)作成と対応範囲検証が完了．初期設定再開障害（defaultuser0）をシステムの復元により解消し，Windows初期設定を再開．[Backup 01（SBK-01）](../Tools/SBK-01.html)を作成し，対応範囲のイメージ検証に成功（3分）．認証・更新・通常再起動の最終確認と実復元試験は未確認．詳細は[SBK-00の復元時注意](../Tools/SBK-00.html)と[整備手帳](MaintenanceLog.html)を参照．64GB標準構成を確立した後に96GBを試験する．A2000の追加搭載可否を確認し，搭載できない場合はRX7での活用を検討する．当時は未実施・未検証．

## 最新進捗（2027-01-02）

**FIAT4500 Normal（旧Standard）基本受入合格．** 冬季約22℃・側板閉鎖・追加ファンなしのRender Testで約15分で温度がほぼ平衡（使用者報告）．終了直前GPU70.4℃／VRAM76.0℃／173.0W，終了約5分後GPU32.5℃，最終アイドル30.1℃／10.4W．[全測定値・グラフ](A4500Acceptance.html)はA4500受入検査第7節．同日SBK-03にNormal保全点作成・対応領域Verify成功（p2非対応）．夏季・最大負荷は未検証．

## 2027-01-01夜〜02未明の進捗

A4500再装着・映像・Windows認識復旧，NVIDIA 621.47更新，GPU-ZでVRAM20GB・Gen4 x16・簡易描画確認．アイドル31.8℃／9.7W，側板開放負荷61.5℃／159.4W．標準構成の基本動作確認済み．[受入検査と1月2日朝の再開手順](A4500Acceptance.html)．TOOLS原本は現D:DOCKで発見，G:移行・E:保全未確認．

## 2027-01-01の日中進捗

P: PIT（LITE-ON 512GB，2018年入手・使用履歴不明の中古品）を認識．内蔵6ドライブのラベルを確認．SMART 95%，データエラー・エラーログ0，Unsafe Shutdowns 220回（再点検で増分0，原因不明）．CrystalDiskMarkのSEQ1M Q8T1は読込み3176.57／書込み1663.87 MB/s（3回・1GiB・使用率93%）．主要な旧データフォルダの確認では重要な保全対象なし．その後全ベーシックデータパーティション化・正常再起動・PIT認識・Unsafe Shutdowns増分0を使用者確認．初期化後SEQ1M Q8T1 R3201.35／W1664.16 MB/s，SMART 95%，長時間負荷・WinRE詳細未確認．Backup03D（ディスク増設完了版）作成・Verify成功．SBK-02の03A〜03D全4世代のVerify完了を使用者報告により確認．[SBK-02](../Tools/SBK-02.html)の正本追加は03Dで一区切りとし，[三媒体相互保全計画](../Documents/MutualBackupPlan.html)を採用．[再利用SSD導入標準手順書](../Documents/ReusedSSD_DeploymentSOP.html)に実測値と未実施工程を集約する．

STW-3125前面パネルと背面増設Cを装着し，主要I/Oを受入検査．前面A3口・背面C高速，前面C低速，SD/TF動作確認．現構成を選択装備として暫定採用．[全測定値・切断試験](IOAcceptance.html) ／ [BENCH-01](../Tools/BENCH-01.html) ／ [BENCH-02](../Tools/BENCH-02.html)．A2000の無加工両端支持を検討中．A4500は夜に再装着・基本動作確認済み．Turbo通電は未実施．

## 前日の進捗（2026-12-31）

64GB標準メモリ構成の初期受入試験合格．内蔵30TBの正式配線・全ストレージ認識，SATA HDD4台のSMART検査，光学ドライブのBlu-ray 1.5GB ZIPコピー・展開が完了（赤＝MB直結，オレンジ＝拡張カード）．SATAデバイス5台の設置・初期動作検証合格．D:を最新システムバックアップ保存先とし，追加2.5インチHDDは見送り．A4500は一時取り外し中，30cmライザー先行実装済み．Backup03C作成成功（A4500未装着，2027-01-01にVerify完了報告）．多機能フロントパネル発注済み（2027-01-01到着予定），装着後にA4500再装着・新DPケーブル検証へ進む．バックアップ用トレイ案は重複のため割愛．負荷時冷却・光学書込み・Turboは未確認．2026-12-31のFIAT4500整備は終了．[構成と配線](Configuration.html)／[整備手帳](MaintenanceLog.html)．

### 同日夜の追加進捗

M2_2にLITE-ON 512GBを装着しUEFI認識，M2_1を優先起動に設定（使用者報告）．公称30.512TB．PITのSMART・データ確認・割当は未実施／未報告．A2000 12GB採用確定（Turbo未検証），背面Type-E→USB-C増設を計画．[機能分担アーキテクチャ](ResourceArchitecture.html)と[AI-MR_Bible](https://ohshimat.github.io/AI-MR_Bible/Sandbox/Architecture/DualAIArchitecture.html)を相互参照する．

## 活動別アカウント運用（2026-12-29確定）

`ohshimat`（ローカルアカウント）は研究工房として，必要最小限のオンライン接続を維持しながらローカル主体で研究環境整備・開発・保守に用いる．`toshikazu`（個人用Microsoftアカウントに関連付け済み）は研究書斎として，メール・オンラインドキュメント等による外部接続を積極的に活用し，論文執筆・文書作成・情報交換を行う．二つの活動Moduleは，共通Protocol・Harnessを介してAI Actor（アカリ）と接続する設計とする．両者は管理者グループに所属する．詳細は[構成](Configuration.html)と[Windowsアカウント管理標準手順](../Documents/WindowsAccountManagement.html)を参照．

## 名称の由来

映画『ルパン三世 カリオストロの城』に登場するフィアット500のイメージに由来する．小さな車体に強力なエンジンを搭載し，日常の買い物からお姫様の救出まで幅広く活躍する機体になぞらえた．

個人で整備できるコンパクトな筐体に，RTX A4500を搭載する研究機の構想と重なる．性能だけでなく，機動力，汎用性，保守性を重視する．

名称・構成の記録：2026-12-24．

## 2027-01-02｜Turbo初期転送試験

[A2000 CUDA転送試験・監視グラフ](GCTTPilot.html) — 538往復，10.01秒，データ全一致，Gen4 x4・復帰確認．[GCTT](../Tools/GCTT.html)を独自ツール化．

## 2027-01-02夜｜Turboアイドル基準値

GPU-Z 2.72.0で両GPU負荷0%・Idle．A4500 28.3℃／14.8W，A2000 27.6℃／3.9W（参考合算18.7W）．[全測定値・評価](GCTTPilot.html)を追記．A2000初期CUDA転送試験とアイドル測定は確認済みだが，両GPU同時高負荷・夏季等の検証は別工程．

## 2027-01-02｜Normal／Turboシステム保全

[SBK-03](../Tools/SBK-03.html)に `FIAT4500_Backup03Normal_20270102` と `FIAT4500_Backup03Turbo_20270102` の2イメージを作成．Normal対応領域Verify成功（8.1分，p2非対応），Turbo Verify完了．二つの復旧基準点．物理ラベル確認，実復元・相互複製未確認．

## 2027-01-02夜｜Turbo現行採用構成

2027-01-02夜，使用者がRTX A2000の固定完了とアイドル状態の安定性確認を報告し，現状のまま継続設置することを決定．Turboを現行採用構成とする．固定方法の詳細・固定強度の定量評価・絶縁／移動耐性・両GPU同時高負荷・長時間負荷・夏季冷却は未確認．

## 2027-01-03｜データ保全へ主作業移行

基準設備成立・SBK正本8世代作成を一区切りとし，研究環境構築に先立って他のドライブの保全を優先する（使用者判断）．[データ整理・保全計画 Ver.0.2](DataPreparationPlan.html)に従いDOCKから着手する．SBK相互補完は独立した残工程として維持．実際のコピー・整理・削除は未確認．
