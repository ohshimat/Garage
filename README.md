# Garage

Research Infrastructure & Maintenance Archive

研究機体・共通整備資産・動態保存の技術資料庫です．

**構造は，できる限り維持する．機能は，活動に応じて柔軟に適応させる．**

Markdownを原本とし，GitHub Pagesで閲覧する．公開可能な情報のみ登録する．写真・技術資料は公開権限と機密情報を確認してから追加する．

[Garageをブラウザで閲覧](https://ohshimat.github.io/Garage/) ／ [Documents：技術文書の目次](Documents/index.md)

## 1. 標準手順一覧（SOP / Workflow）

目的に応じて以下の原本を参照する．各文書の最新版を正とし，ここには手順の全文を重複して掲載しない．

| 手順書 | 主な用途 | 検証状態（各文書参照） |
|---|---|---|
| [Chat-to-GitHub Workflow](Documents/ChatToGitHubWorkflow.md) | チャットでの議論，成果物の作成・登録，検証，共同作業の再開 | Ver.0.4．進捗ごとの随時記録を採用．文書更新・画像経路再確立・分割転送実績あり．環境別再現試験・公開表示確認は継続 |
| [Binary Asset Transfer SOP](Documents/BinaryAssetTransferSOP.md) | バイナリ原本の転送・分割・ハッシュ照合・復元・一時中継後処理 | Ver.1.0．Interceptor実証・ローカル汎用ツール試験成功．ブラウザ等未確認 |
| [System Backup SOP](Documents/SystemBackupSOP.md) | システムのバックアップ，回復メディア，復旧試験，基準状態の保全 | 原本Ver.0.1に基づく公開用概要．実復元試験未完了 |
| [Triple-Media Mutual Backup Plan](Documents/MutualBackupPlan.md) | 設備整備段階の三媒体相互保全・再開手順 | Ver.0.2（2027-01-02）正本8件，Normal／Turbo保全済み，複製未実施 |
| [System Migration SOP](Documents/SystemMigrationSOP.md) | PC間の研究環境移行，移行前整理，三段階の研究環境の再構築 | Ver.0.1．MousePro27からFIAT4500への適用は計画段階 |
| [Reused SSD Deployment SOP](Documents/ReusedSSD_DeploymentSOP.md) | 中古SSDの受入・点検・保全・起動確認・再構成 | Ver.1.1（2027-01-01）．PIT基本受入完了，個別手順・長時間負荷未確認 |
| [I/O Benchmark SOP](Documents/IOBenchmarkSOP.md) | 基準媒体によるUSB・カードリーダー比較 | Ver.1.0．FIAT4500単独測定で実践 |

### 作業目的から手順を探す

| 作業 | 参照先 |
|---|---|
| 新しいチャットでGarageの活動を再開する | [Workflow 第7節](Documents/ChatToGitHubWorkflow.md) |
| 進捗が生じるごとに共有記憶へ還元する | [Workflow 第3.1節](Documents/ChatToGitHubWorkflow.md) |
| 議論からMarkdown文書を作成し，GitHubへ登録する | [Workflow 第3・4節](Documents/ChatToGitHubWorkflow.md) |
| 現物写真・バイナリ資産を登録する | [Workflow 第5節](Documents/ChatToGitHubWorkflow.md) ／ [Binary Asset Transfer SOP](Documents/BinaryAssetTransferSOP.md) |
| Connectorの接続障害や転送失敗を切り分ける | [Workflow 第6節](Documents/ChatToGitHubWorkflow.md) |
| システムイメージを保全し，復元を検証する | [System Backup SOP（S01–S09）](Documents/SystemBackupSOP.md) |
| 設備セットアップまでのイメージを相互保全する | [三媒体相互保全計画](Documents/MutualBackupPlan.md) |
| 新PCの受入・研究環境の移行・機能検証を行う | [System Migration SOP（M01–M11）](Documents/SystemMigrationSOP.md) |
| 中古SSDをデータドライブへ転用する | [Reused SSD Deployment SOP](Documents/ReusedSSD_DeploymentSOP.md) |

## 2. 設計・運用方針と研究ノート

| 文書 | 内容 |
|---|---|
| [Design Principles](Documents/DesignPrinciples.md) | 上位理念，19の設計・運用原則 |
| [Coordinative Intelligence](Documents/CoordinativeIntelligence.md) | AIR，共有記憶，協調知，Actor–Model Separation，Harnessの再現性に関する研究ノート |
| [Research Progress](Documents/ResearchProgress.md) | 研究環境の規模・構成と実証範囲の整理 |

これらは手順書の設計根拠・研究上の考察であり，個別手順の実証結果とは区別する．

### 2026-12-25の活動要約

- FIAT4500：余剰パーツを新フレームで活用する設計意図，Windows 11 Homeの意図的選択，64GB安定後の96GB試験，A2000搭載可否に応じたRX7への資産配分を整理した．詳細は[構成計画](FIAT4500/Configuration.md)．
- 異種研究機ネットワーク：OS・GPUの違いを吸収する連携構想を[Research Progress](Documents/ResearchProgress.md)に整理した．統合実証は未完了．
- Thunderbolt：1～3号機の棚卸し・不具合・設定整備，保守資産A・B・C，3号機改のPlan A／Plan Bを[個体記録](Preservation/Thunderbolt/index.md)に集約した．
- 共通の設計判断を[Design Principles](Documents/DesignPrinciples.md)の実践例に整理した．

## 3. 機体別資料・共通整備資産

| 対象 | 入口・関連資料 |
|---|---|
| FIAT4500 | [機体概要](FIAT4500/index.md) ／ [仕様](FIAT4500/Specification.md) ／ [構成](FIAT4500/Configuration.md) ／ [整備手帳](FIAT4500/MaintenanceLog.md) ／ [機能分担アーキテクチャ](FIAT4500/ResourceArchitecture.md) ／ [実機試験計画](FIAT4500/ResourceAllocationTestPlan.md) |
| MousePro27 | [復旧診断](MousePro27/index.md) |
| HACHIROKU | [機体概要](HACHIROKU/index.md) |
| RX7 | [機体概要](RX7/index.md) |
| TOMCAT | [機体概要](TOMCAT/index.md) |
| XV-Arena | [施設・共通モデル](XV-Arena/index.md) ／ [コンテンツ設計方針](XV-Arena/ContentDesignPrinciples.md) |
| 共通整備資産 | [Tools](Tools/index.md) ／ [映像接続](Tools/DisplayInterface.md) ／ [ストレージ接続](Tools/StorageInterface.md) ／ [電源](Tools/PowerSupply.md) ／ [入力装備](Tools/InputDevices.md) ／ [工具](Tools/MaintenanceTools.md) ／ [回復メディア](Tools/RecoveryMedia.md) ／ [レスキューキット](Tools/RescueKit.md) ／ [RESC-01](Tools/RESC-01.md) ／ [TOOLS-01](Tools/TOOLS-01.md) ／ [Rescuezilla技術解説](Tools/RescuezillaArchitecture.md) ／ [携行セット](Tools/PortableSet.md) |
| 動態保存 | [Preservation](Preservation/index.md) ／ [Thunderbolt（MREAL A1）](Preservation/Thunderbolt/index.md) |

機体資料・台帳は個別資産の現状や構成を示す．正式な標準手順と，構成案・棚卸し・整備記録を混同しない．

## 4. 共同作業の再開

新しいチャットでは，このREADMEを入口とし，関連SOPと対象文書の最新原本を取得する．過去のチャットだけに依存せず，原本・変更履歴・未確認事項から活動文脈を再構成する．

再開指示例：

> Garageの共同作業を再開します．ohshimat/Garage の README.md を最初に参照し，今回の目的に対応するSOPと対象文書の最新版を確認してください．既存の設計判断と構造を維持し，成果物を許可された範囲でGitHubへ反映し，登録結果と未確認事項を報告してください．

## 5. READMEの維持

- 手順書を追加・改訂・統合する際は，READMEの該当項目とブラウザ用のDocuments目次を必要に応じて同時更新する．
- 手順の所在，目的，版，検証状態を記録し，詳細は各原本に集約する．未検証の手順を確立済みとみなさない．
- 成果物の登録後は原本を再取得して照合し，リンク先の存在と閲覧確認の状態を区別する．
- 公開用資料と非公開原本を区別する．認証情報，個人情報，研究機密をREADMEに含めない．

**手順の所在を共有し，活動の再開に必要な記憶へ接続する．**

更新日：2026-12-27．

## 2026-12-31｜公開目次・保全世代の照合

[回復メディア一覧](Tools/RecoveryMedia.md) ／ [SBK-00](Tools/SBK-00.md) ／ [SBK-01](Tools/SBK-01.md) ／ [SBK-02（旧SBK-03）](Tools/SBK-02.md)．[公開トップページ](https://ohshimat.github.io/Garage/)と機体・Tools・Documentsの各目次を更新時に照合する．公開用Markdownと非公開原本を区別し，未確認事項を推定で埋めない．

## 保全世代番号の訂正（2026-12-31）

番号の割り当てミス：媒体を00起算で管理していたが，第3のHDDに通算台数の「03」を割り当ててしまい，SBK-02を飛ばした（使用者確認）．媒体IDのみSBK-02に訂正し，既存イメージ名は変更しない．台帳で媒体IDとイメージ名の組を管理すれば識別できるためであり，バックアップの欠落・作成失敗による欠番ではない（別個のBackup02は作成していないとの使用者説明）．

2026-12-31最終訂正：第3媒体は00起算のSBK-02（旧媒体表記SBK-03）とする．媒体番号とイメージ名は独立して管理する．使用者判断により既存Backup03A／03B／03Cのファイル名は変更せず，次回もBackup03Dとする．先に検討した02A〜02Dへのイメージ改番は採用しない．新しい第4媒体SBK-03ではBackup03から仕切り直す予定．媒体IDと実イメージ名の組で一意に識別する．作成日・検証結果・保存内容は変更しない．実ファイル名・保存先・物理ラベル・NFC URLは現物照合まで確認済みとみなさない．

詳細：[SBK-02](Tools/SBK-02.md)．

## 2027-01-01｜作業再開の基準点

[FIAT4500 I/O受入検査](FIAT4500/IOAcceptance.md) ／ [BENCH-01](Tools/BENCH-01.md) ／ [BENCH-02](Tools/BENCH-02.md) ／ [Turbo支持構造検討](FIAT4500/TurboMountPlan.md) ／ [三媒体相互保全計画](Documents/MutualBackupPlan.md)．PIT基本受入・SBK-02全4世代Verify完了，I/O選択装備暫定採用．次期SBK-03・相互複製・A4500再装着・Turbo実装は残工程．

## 2027-01-02未明｜元旦整備の締め・朝の再開

[A4500受入検査](FIAT4500/A4500Acceptance.md)を再開の基準点とする．PCIe再挿入後認識・映像，621.47，Gen4 x16，簡易描画，側板開放の温度電力測定まで完了．1月2日朝に側板閉鎖比較・必要な負荷試験・次期SBK-03保全へ．TOOLS原本はD:DOCKに残存確認，G:への移行・E:保全・追加配備未報告．A2000・96GB・相互複製は別工程．

## 2027-01-02｜Normal冬季冷却試験完了

[A4500受入検査 Ver.1.1](FIAT4500/A4500Acceptance.md)第7節に全センサー値・SVGグラフ2点・測定点CSVを登録．Standardの呼称をNormalへ変更．冬季側板閉鎖・追加ファンなしで簡易負荷およびアイドル復帰確認済み．夏季・最大負荷・Turboは別途検証．次期SBK-03保全へ．

## 2027-01-02｜携帯整備メディアキット

[PIT KIT-01](Tools/PIT-KIT-01.md)を登録．RESC・TOOLS・BENCHを個体管理したまま一つの携行単位として管理する．NFC固定URL：https://ohshimat.github.io/Garage/Tools/PIT-KIT-01.html ．ケース・ラベル確認済み，2027-01-02 NFCラベル完了（使用者報告）．実収納・実読取り試験は未報告．

## 2027-01-02｜Garage独自GPU受入検査ツール

[GCTT Ver.1.0](Tools/GCTT.md)を登録．一覧・監視・CUDA転送のPowerShellスクリプトと[GPU受入検査SOP](Documents/GPUAcceptanceSOP.md)，[A2000実証記録](FIAT4500/GCTTPilot.md)を保全．TOOLS-01配備指定済み，実媒体コピー・配布版実行未確認．

## 2027-01-02｜無劣化バイナリ分割保全

[Binary Asset Transfer SOP Ver.1.0](Documents/BinaryAssetTransferSOP.md)と[binary_archive.py](Documents/scripts/binary_archive.py)を登録．[Interceptor原本](FIAT4500/manual/interceptor/README.md)の実証から一般化．GitHub接続正常・一括転送失敗を切り分け，全12片照合成功．ローカル分割・復元・破損・競合試験済み．外部中継は既定とせず承認済み例外経路とする．

## 2027-01-02｜SBK-03 Normal／Turboシステム保全

[SBK-03](Tools/SBK-03.md)に `FIAT4500_Backup03Normal_20270102` と `FIAT4500_Backup03Turbo_20270102` の2イメージ作成完了．Normal対応領域Verify成功（8.1分，p2非対応），Turbo Verify完了．物理ラベル写真確認．NFC固定URL：https://ohshimat.github.io/Garage/Tools/SBK-03.html ．旧媒体SBK-02との識別を維持．NFC書込み完了，実読取り・相互複製・実復元未確認．
