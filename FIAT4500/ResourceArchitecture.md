---
layout: default
title: "FIAT4500 — 機能分担アーキテクチャ"
---

# FIAT4500 — 機能分担アーキテクチャ

Version 0.1 — 2026-12-31．教授の設計方針に基づく．ストレージの物理構成・役割分けの実践と，二重AIの物理実装構想を区別して記録する．

**構造は，できる限り維持する．機能は，活動に応じて柔軟に適応させる．**

論理構想は [AI-MR_Bible — 二重AIと機能分担アーキテクチャ](https://ohshimat.github.io/AI-MR_Bible/Sandbox/Architecture/DualAIArchitecture.html) を参照する．本ページは物理資源の役割，運用・整備方針と検証状態を扱う．

## 1．多層ストレージ：機能を持つ記憶空間

| 文字 | 名称 | 媒体 | 役割 |
|---|---|---|---|
| C: | COCKPIT | Crucial P310 1TB NVMe（M2_1） | 操縦席：OS・アプリ・恒常的な制御環境 |
| D: | DOCK | 1TB HDD | 修復施設：最新システムイメージ |
| E: | EMBASSY | 8TB-a HDD | 第二拠点：GARAGEの重要資産の選択的保全 |
| F: | FIELD | 8TB-b HDD | 実験場：広いデータ整理・加工・試行領域 |
| G: | GARAGE | 12TB HDD | 資産基地：研究資産の蓄積・継承 |
| P:（予定） | PIT | LITE-ON CA3-8D512-Q11 512GB NVMe（M2_2） | 高速作業場：活動中のモデル・キャッシュ・一時データ |

公称物理容量はNVMe 1.512TB＋HDD 29TB＝30.512TB（2026-12-31のM2_2認識時点）．ファイルシステム上の使用可能容量ではない．六つの名称は設計上の名称であり，ボリュームラベルやP:割当が実際に設定されたとはみなさない．

### COCKPITとPIT

COCKPITは恒常性・長期安定性を重視する．PITはレース中の高速メンテナンス空間という比喩に基づき，恒常性を求めず，活動ごとに必要なものだけをストックして使う．比較的交換性を高く意識する．

- 再生成・再配置可能なキャッシュや一時ファイルを可能な範囲でPITに配置する．C:の書込み負荷を軽減し寿命保持に寄与することを期待する（効果は未測定）．
- 常用モデルや作業データを必要に応じて展開し，永続的な原本・価値のある成果はGARAGE等へ還元する．FIELD上の成果も唯一のコピーにしない．
- PITの復旧ではキャッシュそのものではなく，モデル原本，依存関係，パス設定，再構築手順を保全する．唯一の重要データをPITに置かない．
- SMARTの総書込み量，残存寿命指標，温度を確認する．媒体交換時のアクセス性・再構築時間も検証する．物理交換は電源遮断後に行う．

DOCKとEMBASSYは同一筐体内の保全領域であり，独立外部バックアップの代替ではない．12TBのGARAGE全体を8TBのEMBASSYに常に収容できるとは限らない．外部世代保全・復元手段を維持する．

## 2．演算資源：二重AIの責務分離

| 物理資源 | 主な割当構想 |
|---|---|
| Core i7-14700（CPU） | サンドボックスのメインプロセス・共有環境／状態管理・処理調停 |
| RTX A4500 20GB | AI Actor：環境内の主体としての認識・判断・行為生成に関わるAI処理 |
| RTX A2000 12GB | AI Frontend：人間の環境とのインタラクションを支援するAI処理（音声・意図理解等） |

二つのAIは役割・主体性が異なる．AI Frontendは人間の活動を支援し，独立したActorであることを前提としない．Actor／Agent，Protocol／Harnessの論理的定義はBibleを参照する．

A2000は12GB版を採用する方針が確定．A4000を補助GPUとする案は主GPUに近い役割・電力・費用となるため優先しない．A4500とA2000は独立したVRAMを持つ（合計32GB，単一VRAMではない）．公称最大GPU電力合計270Wは実測や電源余裕の保証ではない．Turboの固定・PCIeリンク・冷却・電力・同時動作・プロセス割当は未検証．

## 3．構造的安定性の実践と検証

| 原則 | 具体化 |
|---|---|
| Structural Stability | システムと作業資源を分離し，メインプロセス・接続規則を維持する |
| Replaceability | PITやAIモデルを独立に交換・再構築する |
| Module Independence | AI ActorとAI Frontendの責務・実行資源を分ける |
| Recoverability | DOCK・EMBASSY・外部保全を用途別に維持する |
| Continuous Adaptation | 使用状況・経験・検証結果から実装と運用を更新する |

物理媒体の役割分けは既に設計・配置に反映されている．PITの実運用，二重AIの実装・独立性・性能・障害隔離は今後の検証対象であり，ハードウェア分離だけで保証されない．既存19原則の追加ではなく実践例である．

## 4．保全・再開地点（2026-12-31夜）

Backup03CはM2_2増設前に作成成功（Verify未報告）．その後LITE-ON 512GBを装着し，旧SSDから意図せず起動したとの使用者報告．正常終了・取り外し後の再起動を確認し，再装着後のUEFI写真ではM2_1とM2_2の双方にWindows Boot Managerが表示された．M2_1 Crucial P310を第一順位に設定したと報告．実際の設定保存・再起動後の順位維持，PITのSMART・既存データ・初期化・ボリューム設定は未確認．旧起動環境の残存による起動選択を疑うが当初の選択理由は未確定．

次工程はC:からの正常起動確認，PITのデータ保全・健全性検査，必要な場合のみ初期化・設定，前面パネルおよび背面USB-Cの増設（到着状況に応じて別工程），A4500再装着と検証．その後Turboを独立して検証する．

## 5．相互参照

- [AI-MR_Bible：二重AIと機能分担アーキテクチャ](https://ohshimat.github.io/AI-MR_Bible/Sandbox/Architecture/DualAIArchitecture.html) — 論理的責務と検証設計．
- [FIAT4500構成](Configuration.html)／[整備手帳](MaintenanceLog.html)／[仕様](Specification.html) — 物理的な現状・作業履歴．
- [Garage設計・運用原則](../Documents/DesignPrinciples.html) — 共通原則．

Garageで得た実機検証結果をBibleへ還元し，Bibleで形成された論理的要求をGarageの構成・整備計画へ還元する．

## 6．能力と機能の区別（2026-12-31追補）

CPU・GPUの演算能力，SSD・HDDの記憶能力は資源の固有の能力であり，メインプロセス，AI Actor，AI Frontend，COCKPIT，PIT等の活動上の機能を一意に決めるものではない．何をどのように演算するか，何をどのように読み書きするかを活動に応じて適応させる．

| 資源 | 固有の能力 | 機能の具体化・適応対象 |
|---|---|---|
| CPU・GPU | 演算 | 処理対象，モデル，プロセス割当，処理の調停・接続 |
| SSD・HDD | 記憶 | データの種類，配置，アクセス頻度，保全・交換方針 |

COCKPITとPITの役割分けは記憶資源における実践であり，CPU・A4500・A2000の役割分けは演算資源への適用構想である．機能割当は固定的・排他的な制約ではなく，活動・検証結果に応じて再構成する．PITの実運用と二重AIの動作は引き続き未検証．

詳細：[Garage設計・運用原則](../Documents/DesignPrinciples.html) ／ [AI-MR_Bible基本設計原則](https://ohshimat.github.io/AI-MR_Bible/Principles/DesignPrinciples/DesignPrinciples.html)．

## 7．機能割当の比較実験（2026-12-31計画）

同一サンドボックスの論理構造を維持して演算4構成・記憶4構成（最大16候補）を比較する．[実機試験計画](ResourceAllocationTestPlan.html)と[AI-MR_Bibleの研究計画](https://ohshimat.github.io/AI-MR_Bible/Engineering/Experiments/ActivityAdaptiveResourceAllocation.html)に，受入・統制・評価・再現性・記録の方法を整理した．未実施であり，実験結果ではない．

## 8．2027-01-01｜基本受入と選択装備

PIT基本受入完了・Backup03D作成Verify成功，実研究負荷は未検証．多機能パネル・増設Cの主要機能は[I/O受入検査](IOAcceptance.html)に記録．個々の端子の不足は機体全体の他の機能で補完し，選択装備は活動経験に応じて見直す．BENCH基準媒体による同一媒体・経路比較を標準化した．[A2000支持構造検討](TurboMountPlan.html)は物理実装案，二重AI・Turbo実運用未検証．

## 9．2027-01-02未明｜A4500標準構成の基本動作

A4500再装着・認識・621.47・Gen4 x16・簡易描画を確認．[受入検査](A4500Acceptance.html)にアイドル／側板開放負荷の基準値と未確認事項を集約する．CPU内蔵GPUは装着不良時の診断映像経路として利用できた．AI Actor実行・二重AIの演算分担・Turbo・活動適応型資源割当は未検証．

## 2027-01-02｜Normal基準構成の冬季試験

A4500単独をNormal，A2000追加をTurboと呼称する．[冬季冷却・復帰試験](A4500Acceptance.html)第7節に基準データを追加．側板閉鎖・追加ファンなしの簡易負荷合格．AI Actor実負荷・Turbo・夏季・追加ファンの効果は未検証．
