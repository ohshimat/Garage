---
layout: default
title: "Design Principles"
---

# Design Principles

**構造は，できる限り維持する．機能は，活動に応じて柔軟に適応させる．**

Preserve the structure. Adapt the functionality to the activity.

機能の適応には拡張，縮小，抑制，再構成，復帰を含む．性能の最大化を一律の目的としない．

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

## 共同作業の継承

判断理由，実証結果，未確認事項，次の作業を記録する．手順書は人間とAIの共同作業を再開するための道しるべである．

公開用要約：研究資産台帳 Ver.1.4（2026-12-21）およびその後の議論に基づく．
