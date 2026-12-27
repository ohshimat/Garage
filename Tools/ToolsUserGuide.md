---
layout: default
title: "TOOLS User Guide"
permalink: /Tools/ToolsUserGuide.html
---

# TOOLS — 目的別利用ガイド

Version 1.0｜2026-12-27｜初期取得段階

現在のFIAT4500専用USBへの配備状況と利用条件は，[FIAT4500 保守ツール利用ガイド](FIAT4500_Tools_Use_Guide.html)を参照する．以下は初期取得段階の記録を含む．

## 1. このガイドの使い方

何をしたいかを起点として，適切なツール，利用できる条件，基本手順，記録すべき結果を示す．使用条件は，実現可能な利用形態と，そのために必要な準備を中心に記載する．確認できていない許諾は許可済みと扱わない．

2026-12-27の取得作業報告では15パッケージ中14パッケージの配布原本を保全し，SD Formatterは資料を保全した．以下の版は取得報告に基づく初期候補であり，ローカル台帳の直接照合，実機検証，TOOLS-01への複製は未完了である．運用版の確定は検証後に行う．

格納先はTOOLSマスターからの相対パスで示す．実際の版別フォルダと実行ファイルはSoftwareInventory.csvおよび現物を照合する．ライセンスの根拠は各配布原本の付属文書・公式条件・台帳を参照する．

## 2. 記録媒体の健全性を確認したい

**H2testw 1.4** — `Storage/H2testw/`．[公式配布元](https://www.heise.de/download/product/h2testw-50539)

使用条件：正規取得した無償版を，利用・複製条件が確認できた環境で使用する．大学での利用や共用媒体への複製の条件は別途確認する．

1. 検査対象を容量・ドライブ名で照合し，必要なデータを別媒体へ保全する．
2. 対象媒体を指定し，空き領域へテストデータを書き込み，読み戻しを検証する．全容量の検査はデータ保全後の空の媒体で行う．
3. 検証容量，エラー，平均書込み・読込み速度を個体台帳へ記録する．

書込みを伴う検査である．救出対象・故障疑いの媒体には先に実施しない．空き領域だけの検査は全容量の健全性を保証しない．

## 3. HDD・SSDの健康状態を確認したい

**CrystalDiskInfo 9.9.6** — `Storage/CrystalDiskInfo/`．[公式配布元](https://crystalmark.info/ja/download/)

使用条件：MITライセンスの原本を，付属表示・同梱部品の条件を保持して大学・自宅で利用する．共通配備候補．

対象ディスクの型式・容量・シリアルを照合し，SMART情報，温度，使用時間，異常指標等を確認する．取得日と接続方式を個体台帳へ記録する．USB変換器によってSMARTが取得できない場合がある．健康表示が正常でもデータ保全は必要である．

## 4. ストレージの読込み・書込み速度を測りたい

**CrystalDiskMark 9.0.4** — `Storage/CrystalDiskMark/`．[公式配布元](https://crystalmark.info/ja/download/)

使用条件：MITライセンスの原本を，付属表示・同梱部品の条件を保持して大学・自宅で利用する．共通配備候補．

データ保全済みの正常な媒体を選択し，テストサイズ・回数・接続方式を設定する．シーケンシャル／ランダムの読書き性能と測定条件を記録する．書込み負荷を伴うため故障疑いの媒体や救出対象には用いない．

## 5. 起動用USBを作りたい

**Etcher 2.1.12** — `BootMedia/balenaEtcher/`．[公式配布元](https://github.com/balena-io/etcher/releases/tag/v2.1.12)

**Rufus 4.16** — `BootMedia/Rufus/`．[公式配布元](https://rufus.ie/ja/)

使用条件：EtcherはApache-2.0，RufusはGPL v3以降の各条件と同梱部品の条件に従って利用する．大学・自宅の共通配備候補．

Rescuezillaなどの対応イメージの書込みにはEtcherを第一候補とする．Windowsインストール媒体や起動方式を指定する作業にはRufusを候補とする．ISOの公式ハッシュを確認し，書込み先の型式・容量を照合する．書込み先の既存データを保全したうえで実行し，書込み後は実際の起動を確認する．

TOOLS-01はデータ用媒体である．起動用ISOの書込み先には専用または空の別媒体を使用する．

## 6. OSに依存せずシステムをバックアップ・復元したい

**Rescuezilla 2.6.2 64-bit Resolute** — `BootMedia/ISO/`．[公式配布元](https://github.com/rescuezilla/rescuezilla/releases/tag/2.6.2)

使用条件：本体GPL v3と同梱ソフトの個別条件に従う．大学・自宅での起動・保全用途の候補．ISO原本とチェックサムを保持する．

[RESC-01](RESC-01.html)などの専用USBから起動し，対象ディスクと独立した保存先を識別する．バックアップを作成し，イメージの検証を行う．復元は元ディスクを隔離し，予備ディスク等を使う別途承認済みの試験から始める．現行RESC-01の収録版は未確認．

詳細：[Rescuezilla Architecture](RescuezillaArchitecture.html) ／ [System Backup SOP](../Documents/SystemBackupSOP.html)．

## 7. SDカードを規格に沿って初期化したい

**SD Memory Card Formatter** — `Storage/SDFormatter/`．[公式配布元](https://www.sdcard.org/ja/downloads-2/formatter-2/)

使用条件：対象版のEULAを確認し，利用主体が許諾を受け，自ら所有するSDカードを対象とする．現行版の利用許諾ではバックアップ・保管用の複製は合わせて1部までとの取得調査報告がある．大学と自宅の利用主体を区別して確認する．保有旧版は版固有の許諾とOS互換性が確認できれば運用候補とする．

現行版5.0.4との調査報告あり．5.0.3用公式日本語マニュアル（文書版1.11）と条件メモ保全済み，本体の新規取得は同意・版選択待ち．初期化はデータ保全済みのカードを対象とし，容量・カード識別・初期化方式を確認して行う．

## 8. 大量のデータを安全に複製したい

**FastCopy 5.12.1** — `FileManagement/FastCopy/`．[公式配布元](https://fastcopy.jp/)

使用条件：現行通常版は許諾に適合する個人利用，Pro版は購入・認証した対象機体での大学業務・研究利用を候補とする．既存のv4.x以前は版固有の許諾と動作を確認して職場利用の候補とする．新版は原本保全済みでポータブル展開・Pro購入は未実施．

コピー元・先・必要容量を確認し，コピー方式とベリファイを選択する．削除・移動を伴わない複製から開始し，ログと検証結果を保持する．コピー先が一致していることを確認してから元データの整理を判断する．

Windows標準のRobocopyも利用可能な代替候補とする．ミラー・削除指定を使わず，事前の一覧確認を行う．

## 9. 二つのフォルダ・ファイルの内容を比較したい

**WinMerge 2.16.60.2** — `FileManagement/WinMerge/`．[公式配布元](https://winmerge.org/downloads/)

使用条件：本体GPL v2および同梱部品の条件に従って大学・自宅で利用する．共通配備候補．

比較するフォルダを左右に指定し，必要に応じてサブフォルダを含め，内容比較を選ぶ．差異・欠落・同一の結果を確認する．比較のみから始め，同期や削除は別途判断する．重要な複製の完全性確認にはハッシュ照合も併用する．

## 10. ファイルを圧縮・展開し，アーカイブを検査したい

**7-Zip 26.06 Extra** — `FileManagement/7-Zip/`．[公式配布元](https://www.7-zip.org/download.html)

使用条件：LGPL 2.1以降，BSD等の同梱ライセンス条件を保持して大学・自宅で利用する．共通配備候補．取得版はコマンドライン版で，EXE・DLLは未署名だが配布原本の公式ハッシュ照合済みとの報告がある．

アーキテクチャに合う7za.exeを選択し，アーカイブの一覧確認，テスト，別フォルダへの展開を行う．例：`7za.exe l archive.7z`（一覧），`7za.exe t archive.7z`（検査）．展開先を確認し，既存資産との衝突を避ける．

## 11. CPU・メモリ・マザーボードの構成を確認したい

**CPU-Z 3.02.1** — `Hardware/CPU-Z/`．[公式配布元](https://www.cpuid.com/softwares/cpu-z.html)

使用条件：公式無償版を，利用主体・利用環境・複製条件が確認できた範囲で利用する．大学共用配備は確認後の候補．

CPU，マザーボード，Memory，SPDの各画面から型式，容量，規格等を確認し，機体台帳へ記録する．オンラインValidationは別途判断する．

## 12. GPUの仕様・VRAM・接続状態を確認したい

**GPU-Z 2.72.0** — `Hardware/GPU-Z/`．[公式配布元](https://www.techpowerup.com/gpuz/)

使用条件：公式案内に基づく個人・商用の無償利用を候補とする．自宅・大学での利用と第三者への配布を区別し，共用USBへの収録・貸与は許諾確認後に行う．

対象GPUを選択し，型式，VRAM，ドライバ，バス接続，センサーを確認する．複数GPUの場合は個体別に記録する．負荷試験，BIOS操作，外部送信は別作業として扱う．

## 13. 機体の温度・消費電力・冷却状態を調べたい

**HWiNFO 8.70 Portable Build 6150** — `Hardware/HWiNFO/`．[公式配布元](https://www.hwinfo.com/download/)

使用条件：現時点では自宅での個人的な試用に限定する．大学での教育・研究利用は適合する許諾の確認またはライセンス取得後の候補．共通TOOLS USBの複製対象から分離する．具体的な試用期間・機能制限は保全済みEULA・条件メモで確認する．

許諾された環境でSensorsを参照し，温度，電力，クロック，ファン回転等を記録する．負荷試験・センサー公開・Webサーバー起動は別途承認する．

## 14. Windowsの内部動作を詳しく調べたい

**Microsoft Sysinternals Suite（2026-12-27取得）** — `System/Sysinternals/`．[公式配布元](https://learn.microsoft.com/sysinternals/downloads/sysinternals-suite)

使用条件：公式EULAに従い，自身が管理する機体や大学が管理・承認する機体での利用を候補とする．配布・貸与用USBへの収録は許諾確認後に判断する．

| 目的 | ツール |
|---|---|
| 実行中のプロセスの詳細確認 | Process Explorer |
| ファイル・レジストリアクセスの観察 | Process Monitor |
| 自動起動項目の確認 | Autoruns |
| ネットワーク接続の確認 | TCPView |
| メモリ利用の確認 | RAMMap |
| ディスク利用内訳の確認 | DU |
| 電子署名の確認 | Sigcheck |
| CPU対応機能の確認 | Coreinfo |

閲覧・診断から始め，サービス操作，プロセス終了，自動起動設定変更，消去，外部サービスへの照会等は別途判断する．取得報告では153本の実行ファイルの署名検証と個別台帳を保全済み．

## 15. 消失したデータを救出したい

**TestDisk & PhotoRec 7.2（QPhotoRec同梱）** — `DataRecovery/TestDisk-PhotoRec/`．[公式配布元](https://www.cgsecurity.org/wiki/TestDisk_Download) ／ [公式マニュアル](https://www.cgsecurity.org/testdisk.pdf)

使用条件：GPL v2以降と同梱部品の条件に従い，大学・自宅で利用する．共通配備候補．

パーティション調査にはTestDisk，ファイル救出にはPhotoRecまたはQPhotoRecを選択する．対象を識別し，可能な場合は元媒体のイメージを作成してその複製を調査する．救出先は必ず別媒体とする．元媒体への修復書込みは別途判断する．異音・切断・読取り異常がある媒体は反復アクセスを避け，必要に応じ専門的な救出を検討する．

## 16. 配備準備と記録

- 共通配備候補：CrystalDiskInfo，CrystalDiskMark，Etcher，Rufus，Rescuezilla ISO，WinMerge，7-Zip，TestDisk & PhotoRec．同梱部品を含む許諾・必要な表示を確認し，実機検証後に配備する．第三者への再配布時は該当ライセンスの通知・対応ソース提供等の条件を確認する．
- 利用条件の追加確認後に配備候補：H2testw，CPU-Z，GPU-Z，Sysinternals Suite．個人利用と配布・貸与を区別する．
- 版・利用主体・ライセンス選択後の候補：FastCopy，SD Formatter．既存旧版も棚卸しする．
- 自宅個人試用：HWiNFO．共通配備とは分離する．

TOOLSマスターから配備先へは，許諾確認済みのファイルを選択して複製・照合する．管理台帳，利用ガイド，更新手順書を併せて保全し，秘匿情報やライセンスキーは公開・共用資料から分離する．

作業時には対象資産ID，日時，使用ツールと版，接続条件，操作内容，結果，未確認事項を記録する．使用経験を個体台帳と本ガイドへ反映する．

更新：[TOOLS Software Update SOP](SoftwareUpdateSOP.html)（アカリへの定型依頼文を含む）．

関連：[TOOLS-01](TOOLS-01.html) ／ [Rescue Kit](RescueKit.html) ／ [Storage Interface](StorageInterface.html)
