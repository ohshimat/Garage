---
layout: default
title: "Rescuezilla Architecture"
---

# Rescuezilla Architecture — 独立復旧環境の仕組み

2026-12-27｜技術解説・Garageへの適用方針（実機検証前）

## 1. Live USBとブートストラップ

Rescuezillaの起動用ISOは，UbuntuをベースとしたLive Linux環境とディスク保守アプリケーションを包含する．ISOを起動可能な形でUSBに書き込むことで，内蔵SSDのOSとは独立した保守環境を起動できる．単なるISOファイルのコピーとは異なる．

PCのBIOS／UEFIはUSBのブートローダーへ制御を渡す．したがって内蔵OSには依存しないが，ファームウェアの起動機能，CPU・RAM，対応ドライバ，USB起動設定等には依存する．Secure Bootやストレージコントローラの設定，暗号化等によっては追加の確認が必要となる．

## 2. 起動アーキテクチャ

~~~text
         PC Hardware / BIOS・UEFI
                    |
          起動先の選択（Boot Menu）
             /                   \
    内蔵SSDの起動経路      Live USB（RESC-01）
             |                    |
          Windows                GRUB
       （保全対象）               |
                         Linux Kernel + initramfs
                                  |
                         Casper / Root filesystem
                                  |
                         Linux Desktop / Utilities
                                  |
                         Rescuezilla Application
~~~

| 層 | 役割 |
|---|---|
| BIOS／UEFI | ハードウェア初期化・起動先選択 |
| GRUB | 起動メニュー・カーネルとinitramfsの読込み |
| Linux Kernel | CPU・メモリ・デバイス・ファイルシステムの管理 |
| initramfs / Casper | 初期ユーザー空間でLive媒体を検出し，ルートファイルシステムを構成 |
| SquashFS | 圧縮された読み取り専用の基準ファイルシステム |
| Linux Desktop | GUI・ファイル操作・ネットワーク等の実行環境 |
| Rescuezilla | ディスクイメージの作成・復元・検証・複製等の操作 |

公開されているGRUB設定にはCasperを利用した起動とRAMへの読込みモードが定義されている．個別ISOの構成・バージョンはRESC-01の実物で確認する．

## 3. 読み取り専用イメージとRAMの重ね合わせ

Ubuntu Live環境では，読み取り専用のルートファイルシステムと一時的な書込み領域をOverlayで統合する．通常の非永続モードでは，変更されたファイル等をRAM側に保持する．

~~~text
        Application / Linux Desktop
                    |
           Overlay filesystem
              /             \
    RAM上の書込み層       SquashFS基準層
       （一時状態）         （読み取り専用）
~~~

これによってOSを内蔵SSDへインストールせずに実行環境を成立させる．Live環境の設定変更は通常，終了・再起動で失われる．一方，明示的に外部ディスクに保存したデータや復元操作で書き込んだ内容は残る．Live USB自体の読み取り専用性は，接続ディスクの書込み禁止を保証しない．

## 4. Load USB into RAM

Rescuezillaの起動メニューには，LiveイメージをRAMに読み込む選択肢がある．対応する起動モードで完全に起動した後は，起動USBを取り外しても動作を継続できる．通常起動ではUSBを参照し続ける場合があるため，取り外さない．RAM読込みモードでは必要メモリが増える．RESC-01の搭載版・実機での動作は未検証．

## 5. ディスク保守アプリケーション

RescuezillaはClonezilla互換のディスクイメージ等を扱うGUIを提供し，Partclone等の保守ツールを利用する．対応ファイルシステムでは使用ブロック中心のイメージ化が可能だが，暗号化や非対応形式では全領域コピーとなる場合がある．

| 機能 | 役割 |
|---|---|
| Backup | ディスクやパーティションのイメージを独立媒体へ保存 |
| Verify Image | 対応イメージの整合性を検証 |
| Restore | イメージを指定したディスクへ復元 |
| Clone | ディスク間を直接複製 |
| Image Explorer | 対応イメージ内のファイルを参照（形式・版による制約あり） |

イメージ検証と復元後のOS起動確認は異なる．Restore・Cloneは対象ディスクを上書きするため，初回実復元試験では元ディスクを隔離し，消去可能な予備ディスクを用いる．

## 6. Garageにおける位置づけ

**Independent Recovery Environment（独立復旧環境）** を設計上の考え方として提案する．保全対象とは独立した実行環境から，通常の研究環境を保全・復旧する．起動媒体，保全対象，バックアップ保存先を物理的に分離する．

~~~text
  RESC-01（起動環境）
          |
  Rescuezilla（保守処理）
          |
  内蔵SSD（保全対象） ── Backup ──> 別のHDD・SSD（イメージ）
                     <── Restore ──
~~~

研究基盤の可搬性（Portability）と復旧可能性（Recoverability）を支える考え方である．Live USBによるハードウェア診断環境や専用研究実行環境への展開も検討できるが，GPU・XRデバイス等の互換性と実行環境の再現性は別途検証が必要である．設計原則への正式追加は未承認．

## 7. 参照・検証

公式資料（2026-12-27参照）：

- [Rescuezilla — Download](https://rescuezilla.com/download)：Live USBの作成・起動．
- [Rescuezilla — Help](https://rescuezilla.com/help)：非永続環境とRAM読込みモード．
- [Rescuezilla — GRUB設定（公開ソース）](https://github.com/rescuezilla/rescuezilla/blob/master/src/livecd/image/boot/grub/grub.cfg)：カーネル起動設定・Casper・RAM読込み．
- [Ubuntu Casper manpage](https://manpages.ubuntu.com/manpages/noble/man7/casper.7.html)：Live媒体の検出・Overlay構成．
- [Rescuezilla — ソースリポジトリ](https://github.com/rescuezilla/rescuezilla)：イメージ形式・機能・実装．

本ページは公開資料に基づく技術概要であり，RESC-01のISOの版，実機起動，RAMモード，バックアップ・復元の検証結果ではない．実機検証は[RESC-01](RESC-01.html)および[Rescue Kit](RescueKit.html)で管理し，[System Backup SOP](../Documents/SystemBackupSOP.html)に従う．

更新日：2026-12-27．
