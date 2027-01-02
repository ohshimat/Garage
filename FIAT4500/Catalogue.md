---
layout: default
title: "FIAT4500 — Automotive Catalogue"
permalink: /FIAT4500/Catalogue.html
---

# FIAT4500 — Automotive Catalogue

Version 1.0｜2027-01-02．車のパンフレット風の構成を，編集可能なPowerPoint 5枚と対応SVGに再作図した．生成画像案の誤りを正本台帳とメーカー仕様に照合し，修正できる形で保全する．

**[編集用 PowerPoint（5枚）](manual/catalogue/FIAT4500_Catalogue_v1.0_20270102.pptx)** ／ [図形・文字・座標の原データ（JSON）](manual/catalogue/Catalogue_EditableScene.json)

## 1. 表紙｜研究を，加速する．

![01_Cover](manual/catalogue/01_Cover.svg)

[SVG原図](manual/catalogue/01_Cover.svg)

## 2. コンセプト・設計方針

![02_Concept](manual/catalogue/02_Concept.svg)

[SVG原図](manual/catalogue/02_Concept.svg)

## 3. システム接続構成

![03_System_Topology](manual/catalogue/03_System_Topology.svg)

[SVG原図](manual/catalogue/03_System_Topology.svg)

## 4. 主要仕様・ドライブ構成

![04_Storage_and_Specifications](manual/catalogue/04_Storage_and_Specifications.svg)

[SVG原図](manual/catalogue/04_Storage_and_Specifications.svg)

## 5. Normal／Turbo・Garage保守環境

![05_Grades_and_Service](manual/catalogue/05_Grades_and_Service.svg)

[SVG原図](manual/catalogue/05_Grades_and_Service.svg)

## 修正点・編集上の注意

- E: EMBASSY（重要資産の選択的保全），F: FIELD（実験・加工）に統一．D: DOCKは最新システムイメージ保存先．NVMeは1.512TB，HDDは29TB．
- CPU直結PCIE1 → A4500（実測Gen4 x16），CPU直結M2_1 → C:，B760経由PCIE3 → 30cmライザー → A2000（実測Gen4 x4），B760経由M2_2 → P:，SATA・I/Oの経路を分離．SATA拡張カードの物理スロット番号・各SATAポート番号は未確定扱い．
- 研究機能の概念図と電気的な接続図を分離．描画・VRAM・AIの割当構想・検証状態を区別．Turboは仮装着・初期CUDA転送試験済み，最大負荷・実モデル・同時負荷・長時間・復帰試験未確認．
- 表紙の筐体は編集可能な模式イラストであり，現物の写真・寸法・正確な部品配置図ではない．生成画像そのものは未収録．
- PowerPointの文字・矩形・円・線・接続線はネイティブ図形．線の端点は独立編集できるが，移動先の図形への自動追従は設定していない．Office実機でのレンダリング・編集は未確認．ZIP内部CRC・パーツ数と図形のスライド内座標を機械的に確認した．SVGとPowerPointではフォントや折返しが異なる場合がある．

根拠：[機能分担アーキテクチャ](ResourceArchitecture.html) ／ [構成](Configuration.html) ／ [仕様](Specification.html) ／ [初回GCTT実証](GCTTPilot.html) ／ [ASRock B760M Pro RS/D4 公式仕様（Slots / Storage）](https://asrock.com/mb/intel/B760M%20Pro%20RSD4/)．旧版は[Visual Manual](VisualManual.html)に保全する．
