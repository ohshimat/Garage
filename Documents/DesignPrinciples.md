---
layout: default
title: "Design Principles"
---

# Design Principles

**構造は，できる限り維持する．機能は，活動に応じて柔軟に適応させる．**

Preserve the structure. Adapt the functionality to the activity.

機能の適応には拡張，縮小，抑制，再構成，復帰を含む．性能の最大化を一律の目的としない．

## 能力と機能の区別：活動に応じた適応（2026-12-31）

**能力は物理資源に備わり，機能は活動との関係の中で具体化される．**

ハードウェアには元来の機能がある．CPUやGPUは演算を行い，ストレージはデータを保存する．しかし，それだけでは，システムが活動において担う機能は厳密には定まらない．何をどのように演算するのか，何をどのように読み書きするのかを，活動に応じて適応させることが重要である．

| 概念 | 意味 |
|---|---|
| Capability（能力） | 物理資源が提供できる処理・記憶等の能力と制約 |
| Function（機能） | 活動目的に即して具体化される責務，処理対象，処理方法および運用方法 |
| Activity（活動） | 機能を構成・適応させる目的と文脈 |

元来の機能を否定するのではなく，それを利用して実現する活動上の機能と区別する．能力は機能の実現可能性を制約するが，機能を一意には決定しない．活動の目的から必要な機能を定め，物理資源の能力・制約に照らして割当，接続，処理方法，運用規則を構成する．活動を通じた経験・検証からこれらを見直す．

既存構造を可能な限り維持しながら，機能の割当と運用を変えることで活動能力の適応を目指す．これは Structural Stability，Functional Evolvability，Configurational Flexibility，Continuous Adaptation の意味を具体化する補足であり，新たな設計原則の追加ではない．

FIAT4500では，同じ記憶能力を持つSSDにCOCKPITとPITという異なる機能を与える．恒常性・書込み負荷・保全・交換方針はその役割に応じて異なる．CPU・メインGPU・サブGPUへのメインプロセス・AI Actor・AI Frontendの割当も同じ考え方に基づく．詳細は[機能分担アーキテクチャ](../FIAT4500/ResourceArchitecture.html)を参照する．

相互参照：[AI-MR_Bibleの設計原則](https://ohshimat.github.io/AI-MR_Bible/Principles/DesignPrinciples/DesignPrinciples.html)．

## 設計・運用原則（19項目）

| 原則 | 意味 |
|---|---|
| Asset Ownership | 資産の自己保有・管理 |
| Module Independence | モジュールの独立性 |
| Structural Stability | 構造の安定性 |
| Replaceability | 交換可能性 |
| System Portability | システムの可搬性 |
| Physical Portability | 物理的可搬性 |
| Context Portability | 作業文脈の可搬性 |
| Architecture Scalability | アーキテクチャの拡張性 |
| Configurational Flexibility | 構成の柔軟性 |
| Operational Autonomy | 運用上の自律性 |
| Personal Maintainability | 個人による保守可能性 |
| Human Agency | 人間の主体性 |
| Embodied Computing Experience | 身体性を伴うコンピューティング体験 |
| Reproducibility | 再現性 |
| Recoverability | 回復性 |
| Functional Evolvability | 発展性 |
| Design for Failure | 故障を前提とした設計 |
| Operational Preservation | 動態保存 |
| Continuous Adaptation | 継続的適応 |

## 資産管理への適用

Container Thinking（コンテナ思考）：機能単位で資産を集約し，活動に応じて選択する．Functional Packaging（機能単位のパッケージ化）とAsset Readiness（資産の即応性）は運用方法の整理案である．

## 2026-12-25の実践例

| 方針 | 実践・検証対象 |
|---|---|
| 既存資産の再構成 | [FIAT4500](../FIAT4500/)：新しいフレームに余剰パーツを活かし，機体群全体で資産を配分する |
| 異質性への適応 | OSの違いを排除せず，共通Protocolと個別Harnessで相違を吸収する研究機ネットワークを構想する |
| 段階的検証 | 64GBの安定した基準構成を確立し，96GBへの増設を試験する．復帰可能性を維持する |
| 拡張余地の維持 | 空きスロットを埋めること自体を目的としない．必要性と投資効果に応じて構成を選択する |
| 棚卸しと整備 | 現物確認と明確な不整合の修正を並行し，変更前後・検証結果を記録する |
| 動態保存と復旧 | [Thunderbolt](../Preservation/Thunderbolt/)：現行機と保守資産を保全し，別機体による再構築・差し替え・復帰を検証する |

上記は既存19原則の具体的適用であり，新たな原則の追加ではない．実施済みの棚卸し・設定調整と，未実施の構成変更・統合検証を区別する．

**異質性を排除せず，異質性を吸収するアーキテクチャを育てる．**

## 2026-12-31の実践例：配線・保守性

[FIAT4500整備](../FIAT4500/MaintenanceLog.html)から得た知見を既存のPersonal Maintainability，Replaceability，Configurational Flexibility，Recoverability等に還元する．

- GPUはPCIe固定ラッチを解除してから抜く．大型部品で隠れる接続部は先行配線する．
- SATA信号線は接続元で色分けし，識別性を高める．L字ケーブルは折れ方向と筐体クリアランスまで考慮する．上折れ・下折れの保守部品を確保することを候補とする．
- 装備後もアクセスできる予備ポート，ファンとの干渉回避，電源コネクタの到達距離を設計に含める．ライザー長30cmはFIAT4500の現物知見であり，他機体へ一般化しない．
- 追加HDDが物理的に困難なら既存の資源とデータ配置で目的を実現する．同一筐体内バックアップと独立媒体の保全を区別する．
- 保守ガイドは配備済み外部ツールだけでなくOS標準機能も目的別に案内する．

面ファスナーによる着脱可能な結束を活用し，色分けによる識別性と配線の再構成可能性を両立する．信号線・電源線・ライザーを過度に締め付けず，装備後の干渉を再確認する（2026-12-31 FIAT4500で実践）．

### 組立順序・機能集約（2026-12-31）

- 大型GPUで隠れる内部端子の配線と増設を先に実施し，着脱回数を抑える．将来のSSD増設時にはCPUクーラー等の取り外し条件も現物確認する．
- 空きベイと内部端子を再配分して活動能力を拡張する．重複する装備は省き，必要な機能と復帰可能性を維持する．FIAT4500では多機能フロントパネルを発注し，バックアップ用トレイ案を割愛した．パネルとTurboは未検証．
- 構成変更の途中でも独立した保全点を設定する．03CはGPU未装着で作成成功，Verifyは未報告．バックアップ作成・検証・実復元を区別する．

小型車体に演算・資料保管・媒体アクセス・自己保守機能を集約する移動指揮車の比喩は，Operational AutonomyとPersonal Maintainabilityの実践として位置づける．新規原則の追加ではない．

## 2026-12-31｜構造的安定性と機能分担

[FIAT4500の機能分担アーキテクチャ](../FIAT4500/ResourceArchitecture.html)と[AI-MR_Bibleの二重AI構想](https://ohshimat.github.io/AI-MR_Bible/Sandbox/Architecture/DualAIArchitecture.html)を相互参照する．ストレージの責務分離は物理構成・運用設計に反映済み．COCKPITは恒常性，PITは交換性，DOCK・EMBASSYは回復性を重視する．演算系ではCPU・A4500・A2000をメインプロセス・AI Actor・AI Frontendに対応させる構想．PITの実運用と二重AIは未検証．既存19原則の実践であり追加ではない．

## 共同作業の継承

判断理由，実証結果，未確認事項，次の作業を記録する．手順書は人間とAIの共同作業を再開するための道しるべである．

公開用要約：研究資産台帳 Ver.1.4（2026-12-21）およびその後の議論に基づく．

## 2027-01-01｜判断経緯の保全・判断の独立性・選択装備

- 判断経緯の保全（Decision Traceability）：訂正・意図的な例外・理由を残す．SBK-02の媒体番号訂正とイメージ名維持，容量に余裕があっても03Dで世代を区切る理由を記録する．
- 判断の独立性（Independence of Judgment）：観測事実・確認事実・評価・未確認事項を分け，根拠のない推察で後続判断を誘導しない．中古SSDの来歴は不明のまま扱う．I/Oの内部回路は実測で確定できた範囲のみ記録する．
- 選択装備（Optional Equipment）：センターコンソールのオーディオやナビのように，交換可能なI/O装備を活動に応じて選択する．個々の製品の最大性能を追わず，機体全体として目的を満たす構成を採用し，活動経験で見直す．
- 基準媒体による比較：同一媒体・同一条件を維持して接続経路の差を測る．[I/O検査標準手順](IOBenchmarkSOP.html)．

既存19原則の具体的適用・記録方針の補足として扱い，番号付き原則の数は変更しない．

## 2027-01-02｜進捗単位の共有記憶への還元

共同活動で意味のある進捗が生じるごとに，Garageまたは活動に対応するドキュメントへその都度還元する方針を使用者が採用．セッション終了時の一括整理に依存しない．実施結果・判断・根拠・検証範囲・残課題を記録し，登録後に照合する．未反映・公開表示未確認を区別する．SBK-03のNormal記録欠落を訂正した経験を運用に反映した．既存の共同作業継承・判断経緯保全の具体化として扱い，番号付き原則数は変更しない．詳細：[Chat-to-GitHub Workflow Ver.0.4 第3.1節](ChatToGitHubWorkflow.html)．
