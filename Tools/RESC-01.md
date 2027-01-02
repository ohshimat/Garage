---
layout: default
title: "RESC-01 — Rescue USB"
permalink: /Tools/RESC-01.html
---

# RESC-01 — Rescue USB

Garage全体で共用するRescuezilla専用起動USBメモリ．2026-12-27現物確認．

| 項目 | 内容 |
|---|---|
| 管理ID | RESC-01 |
| 容量 | 32GB（本体表記） |
| インターフェース | USB 3.0（使用者報告） |
| 用途 | 外部起動，システムイメージのバックアップ・復元 |
| 配備 | Garage共通レスキューキット |
| 外観 | 蛍光緑色のRESCUEラベル，ストラップ付き |
| NFC | 裏面にタグ装着済み．2026-12-27 URL書込み完了（使用者報告）．蛍光テープで補強済み．補強後の読取り・ページ表示は未確認 |
| ソフトウェア | Rescuezilla専用として管理．実機起動成功（2026-12-28）．ISOの版・作成時の記録は別途確認 |
| 状態 | FIAT4500で起動・バックアップ実証済み．実復元未試験 |

![RESC-01 表面：RESCUEラベル](images/RecoveryMedia/RESC-01_01.jpg)

![RESC-01 裏面：32GB表記とNFCタグ](images/RecoveryMedia/RESC-01_02.jpg)

## 整備履歴：ラベル補強（2026-12-27）

NFCタグの端が剥がれないよう，蛍光緑の識別テープを筐体側面まで回して補強した．補強前の写真も履歴として保持する．補強後の読取りは未確認．

![RESC-01 補強後](images/RecoveryMedia/RESC-01_03.jpg)

共通の装着上の注意は[Rescue Kit](RescueKit.html)を参照．

## NFC参照先（固定URL）

[https://ohshimat.github.io/Garage/Tools/RESC-01.html](https://ohshimat.github.io/Garage/Tools/RESC-01.html)

2026-12-27：使用者よりNFCタグへの書込み完了の報告あり．上記URLを登録先として管理し，スマートフォンでの読取り・ページ表示を次の検証項目とする．金属外装の影響で読取りが不安定な場合は，耐金属タグまたは適切なスペーサーを検討する．タグには回復キー・認証情報等を格納しない．

## Rescuezillaの仕組み

内蔵OSに依存せず，BIOS／UEFIからUSB上のLive Linuxを起動する独立復旧環境である．[Rescuezilla Architecture — 技術解説](RescuezillaArchitecture.html)に起動構造，RAMとOverlay，ディスク保守機能を整理する．

## 初回実戦投入（2026-12-28）

FIAT4500のF11 Boot Menuで `UEFI: Sony Storage Media 1.00, Partition 2` を選択し起動成功．BIOS設定変更不要．当初はTOOLS-01（Transcend 64GB）を誤接続していたため起動できなかった．媒体のラベルと起動メニューのメーカー・容量を照合する．[SBK-00](SBK-00.html)へのバックアップ作成・対応範囲検証が完了した．

## 検証・維持

- ISOのバージョン・取得元・チェックサム・作成日を記録する．既に起動メディアを作成済みの場合は再書込みせず，先に内容を確認する．
- 各機体で外部起動と内蔵ディスク認識を確認する．復元試験では元ディスクを隔離し，消去可能な予備ディスクを用いる．
- 起動USB自体はバックアップの保存先にしない．通常の保守ソフトウェア用USB [TOOLS-01](TOOLS-01.html) とも分離する．
- NFCのURLは媒体の更新時にも維持し，履歴・検証結果を本ページに追記する．

関連：[Recovery Media](RecoveryMedia.html) ／ [Rescue Kit](RescueKit.html) ／ [System Backup SOP](../Documents/SystemBackupSOP.html)

更新日：2026-12-28．

2027-01-02追記：携行時の管理先として[PIT KIT-01](PIT-KIT-01.html)を登録．個別管理ID・NFC・配備条件は維持する．実収納の照合は未確認．
