---
layout: default
title: "FIAT4500 保守ツール利用ガイド"
permalink: /Tools/FIAT4500_Tools_Use_Guide.html
---

# FIAT4500｜やりたいことから引く保守ツール利用ガイド

2026-12-27（日本時間）．準備・照合を行った後，TOOLS-01はFIAT4500専用とする．貸与・共同配布用ではない．RESC-01は別の起動専用媒体とし，TOOLS-01にはISOを通常のファイルとして置く．

2026-12-31追記：USB収録外のWindows標準診断ツールを追加．既存のUSB配備情報は初期の記録であり，現在の現物との照合は別途行う．

## 利用条件レベルの見方

- **USB配備済み**：TOOLS-01に収録し，書込み後のSHA-256を照合済み．FIAT4500での起動・実行は未試験．
- **FIAT4500で直接取得**：USBにはコピーせず，必要になった時に開発元からFIAT4500上で取得し，その版の条件で利用する．直接取得は，別媒体への複製や機関利用を無条件に許可するものではない．
- **条件を満たしたら導入**：対象機器の承認，利用許諾，対象版の確認などを済ませてから利用する．現時点ではUSB未配備．
- **Windows標準**：対象機のOSに備わる機能．USB収録や追加取得は不要．
- **別用途に限定**：本資料のFIAT4500保守セットには含めず，指定の用途だけに使う．

**いま持ち出せるもの：9件・1,640ファイル（約3.06 GB）．** 下記の「USB配備済み」が対象．ファイル照合と動作試験は別．版・取得元・原本のSHA-256は非公開の管理台帳で管理する．手順・更新は[既存利用ガイド](ToolsUserGuide.html)と[更新標準手順書](SoftwareUpdateSOP.html)を参照する．USBのドライブ文字は固定しない．

## SSD・HDDの健康状態を見たい

<a id="tool-crystaldiskinfo"></a>

### CrystalDiskInfo 9.9.6 Standard｜USB配備済み
- **使える条件**：MITの通知と同梱部品の表示を保持したまま利用する．
- **やり方**：`TOOLS/Storage/CrystalDiskInfo/` の対応する実行ファイルを使い，対象ディスクの型式・温度・SMARTを確認する．まずは表示のみ．

## ディスクのファイルシステムを検査したい

**チェックディスク（CHKDSK）｜Windows標準** — USB収録・追加インストール不要．ファイルシステムの論理的な整合性を確認する．SMARTによる物理的な健康状態の確認とは異なる．

1. 対象ドライブをドライブ文字・容量・ラベルで照合する（以下の `E:` は例）．管理者権限のターミナルまたはコマンドプロンプトを開く．
2. NTFSでは `chkdsk E: /scan` でオンライン検査を行う．その他の対応ファイルシステムではまず `chkdsk E:` で修復指定なしの確認を行う．
3. 修復が必要な場合はデータを別媒体へ保全し，対象を再確認してから `chkdsk E: /f` を実行する．使用中のシステムドライブ等では再起動時の検査を求められることがある．
4. `/r` は不良セクタの検査と読取り可能な情報の回復を試みる指定（`/f` を含む）であり，長時間・高負荷になり得るため通常の点検では使用しない．
5. 対象・実行コマンド・検査結果・修復の有無を記録する．イベントビューアーの「Windowsログ → Application」で Chkdsk または Wininit の記録も確認できる．

異音，切断，SMART異常等がある故障疑いの媒体や救出元には修復や反復検査を先行させず，データ保全・救出を優先する．CHKDSKで異常なしでも媒体の物理的健全性は保証されない．

## SSD・HDDの速度を測りたい

<a id="tool-crystaldiskmark"></a>

### CrystalDiskMark 9.0.4 Standard｜USB配備済み
- **使える条件**：MITの通知と同梱部品の表示を保持する．
- **やり方**：`TOOLS/Storage/CrystalDiskMark/` から起動し，対象ドライブを確認して測定する．書込みテストを伴うので，障害疑いの媒体や救出元には使わない．

## USBメモリの容量・読み書きを検査したい

<a id="tool-h2testw"></a>

### H2testw 1.4｜FIAT4500で直接取得
- **使える条件**：[Heise公式配布ページ](https://www.heise.de/download/product/h2testw-50539)では無料．既保全版の説明書には専用USBへの複製条件が明示されていないため，TOOLS-01にはコピーしない．
- **やり方**：必要時にFIAT4500で取得し，内容を退避した試験対象だけを選ぶ．空き領域にテストデータを書き込むため，TOOLS-01自体やデータ救出元には実施しない．

## SDカードを初期化したい

<a id="tool-sdformatter"></a>

### SD Memory Card Formatter 5.0.3｜条件を満たしたら導入
- **使える条件**：教授が対象版の[公式利用許諾](https://www.sdcard.org/ja/downloads-2/formatter-2/)を確認し，該当する利用主体・管理機器・媒体の範囲内で使う．既確認の条項では保管・バックアップを合わせて1コピーまで．取得自体が同意の対象なので，専用USBであっても無同意では取得・複製しない．
- **状態**：条件メモと日本語マニュアルのみ保全済み．本体は未取得．初期化は別途，退避後に対象を特定して行う．

## 起動メディアを作りたい／バックアップ・復元を始めたい

<a id="tool-etcher"></a>

### Etcher 2.1.12｜USB配備済み
- **使える条件**：Apache-2.0およびChromium等の同梱部品の通知を保持．`TOOLS/BootMedia/balenaEtcher/` に配布ZIP・展開物・ライセンスを収録済み．
- **やり方**：対応するイメージと，消去してよい別のUSBを選ぶ．TOOLS-01は書込み先にしない．

<a id="tool-rufus"></a>

### Rufus 4.16 Portable｜USB配備済み
- **使える条件**：GPL v3以降に従う．`TOOLS/BootMedia/Rufus/` に原本を収録済み．
- **やり方**：Windowsインストール媒体などを作る場合，起動方式と書込み先を確認する．TOOLS-01には書き込まない．

<a id="tool-rescuezilla"></a>

### Rescuezilla 2.6.2 Resolute｜USB配備済み（ISO原本）
- **使える条件**：本体のGPLと同梱パッケージの条件に従う．`TOOLS/BootMedia/ISO/` にISO原本と公式チェックサム資料を収録済み．
- **やり方**：TOOLS-01上のISOは保存用．起動は専用のRESC-01から．イメージ保存先はさらに別のドライブを使い，元ディスク・保存先を識別してから進める．起動確認，イメージ検証，復元試験は別工程．

<a id="tool-fastcopy"></a>

## 大量のファイルをコピー・照合したい

### FastCopy 4.2.2｜USB配備済み（インストーラーのみ）
- **使える条件**：[開発元の比較表](https://fastcopy.jp/help/fastcopy.htm)では旧v4系は職場利用可．旧版の安全性・Windowsとの互換性を確認し，FIAT4500専用運用とする．第三者への再配布は別判断．
- **やり方**：`TOOLS/FileManagement/FastCopy/Legacy-4.2.2/` に署名・ハッシュ確認済みの原本を収録．USBから起動できるポータブル構成ではない．導入後は小さな試験フォルダでコピーと照合を確認し，移動・同期削除は初回試験では使わない．旧版の取得・条件記録．

### FastCopy 5.12.1｜条件を満たしたら導入
- **使える条件**：[開発元の案内](https://fastcopy.jp/)に従い，大学を含む職場での継続利用にはProが必要．個人・家庭での非営利利用は別条件．
- **状態**：マスターに原本のみ．TOOLS-01にはコピーしない．ポータブル構成と利用条件．

## 2つのフォルダ・ファイルを比較したい

<a id="tool-winmerge"></a>

### WinMerge 2.16.60.2 x64｜USB配備済み
- **使える条件**：本体GPL v2および同梱部品の条件・通知を保持する．
- **やり方**：`TOOLS/FileManagement/WinMerge/` の展開物から2つの対象を選び，差分を表示する．比較が済むまではマージ・上書きをしない．

## ZIP・7zを展開・検査したい

<a id="tool-7zip"></a>

### 7-Zip 26.06 Extra｜USB配備済み
- **使える条件**：取得したExtra版のLGPL 2.1以降と同梱のBSD等の通知を保持する．
- **やり方**：`TOOLS/FileManagement/7-Zip/` のコマンドライン版．機体に合う実行ファイルを選び，まず一覧・テストを行い，展開は別フォルダにする．GUIインストーラー版ではない．

## 読めなくなったディスクからデータを救出したい

<a id="tool-testdisk-photorec"></a>

### TestDisk／PhotoRec 7.2（QPhotoRec含む）｜USB配備済み
- **使える条件**：本体GPL v2以降と同梱部品の条件に従う．`TOOLS/DataRecovery/TestDisk-PhotoRec/` に原本・展開物・公式マニュアルを収録済み．
- **やり方**：パーティション調査はTestDisk，ファイル救出はPhotoRec／QPhotoRec．まず元媒体を識別し，可能ならイメージの複製を調べる．救出先は別媒体とし，元媒体への修復書込みは別判断．利用条件記録．

## CPU・GPU・センサーを確認したい

<a id="tool-cpu-z"></a>

### CPU-Z 3.02.1｜FIAT4500で直接取得
- **使える条件**：[CPUID公式ページ](https://www.cpuid.com/softwares/cpu-z.html)はWindows版をフリーウェアと案内．既保全版で複製条件の明記を確認できなかったため，TOOLS-01にはコピーしない．大学管理機では学内ルールに従う．
- **やり方**：必要時にFIAT4500上で公式英語ZIPを取得し，CPU・メモリ情報を確認する．ベンチマークとオンライン送信は初回確認に含めない．

<a id="tool-gpu-z"></a>

### GPU-Z 2.72.0｜FIAT4500で直接取得
- **使える条件**：[開発元](https://www.techpowerup.com/download/techpowerup-gpu-z/)は個人・業務利用を無料と案内．貸与しない専用USBでも，バックアップ複製条件の明記は未確認．直接取得を運用上の既定とし，USBにコピーしない．利用条件記録．
- **やり方**：FIAT4500上で公式Standard版を取得し，GPUとドライバ情報を確認する．負荷試験・BIOS操作・情報の送信は初回確認に含めない．

<a id="tool-hwinfo"></a>

### HWiNFO 8.70 Portable 通常版｜別用途に限定
- **使える条件**：今回取得分は教授の指定により自宅での個人試用のみ．大学・研究業務の必要が生じたら，その用途に合う許諾を確認する．FIAT4500保守セットと混ぜない．
- **状態**：マスターに原本と条件記録を保全．TOOLS-01には未収録．[通常版・Pro版と利用条件](https://www.hwinfo.com/licenses/)．

## メモリの健全性を検査したい

**Windowsメモリ診断（Windows Memory Diagnostic）｜Windows標準** — USB収録・追加インストール不要．メモリ増設・交換後や不安定動作時に，RAMの読書きエラーを検査する．CPU-Zによる容量・SPD・動作速度確認とは別の工程である．

1. 作業中のファイルを保存し，実行中の処理を終了する．
2. `Win + R` から `mdsched.exe` を実行する．必要に応じて管理者権限を使用する．
3. 「今すぐ再起動して問題の有無を確認する」を選択する（次回起動時に検査する選択肢もある）．まず標準テストを行う．
4. Windows再起動後，結果通知またはイベントビューアー（`eventvwr.msc`）の「Windowsログ → システム」でソース `MemoryDiagnostics-Results` を確認する．
5. 実施日時，メモリ構成，テスト種別，エラー有無を機体台帳に記録する．エラーがあれば正常運用に進まず，装着・設定・個体を切り分ける．

標準テストで異常なしでも全条件の安定性を保証しない．必要に応じて拡張テストや独立した起動型メモリ検査を追加する．

## Windowsのプロセスや自動起動を調べたい

<a id="tool-sysinternals"></a>

### Microsoft Sysinternals Suite｜条件を満たしたら導入
- **使える条件**：[Microsoftの使用許諾](https://learn.microsoft.com/en-us/sysinternals/license-terms)に従い，教授自身の機器または大学が管理し使用を承認した機器で使う．同一利用主体が専用USBを導入用に使うことと第三者への配布は別．専用USBでの導入を一律に不可とはしないが，追加配備はしていない．
- **やり方**：必要なツールを[Microsoft公式](https://learn.microsoft.com/sysinternals/downloads/sysinternals-suite)から取得し，まず表示・確認に限定する．学内管理機での利用は承認を確認する．[許諾確認記録](https://learn.microsoft.com/en-us/sysinternals/license-terms)．

関連：[Tools](index.html) ／ [TOOLS-01](TOOLS-01.html) ／ [RESC-01](RESC-01.html)

## 2026-12-31追記：機体上の動作実績

[整備手帳](../FIAT4500/MaintenanceLog.html)ではCrystalDiskInfo・CrystalDiskMark・CPU-Z・Windowsメモリ診断等の実機利用実績を確認できる．USBからの直接実行・全ソフトの動作試験とは区別する．初期配備情報は[TOOLS-01](TOOLS-01.html)を参照し，現行媒体との照合を継続する．

## 2027-01-01夜｜実機での利用確認とGPU-Z

TOOLS-01にはHardwareフォルダなし（現物写真）．GPU-ZはUSB未配備．旧MousePro27の1TB HDD＝現D:DOCK上のTOOLS原本発見後，GPU-Z2.72.0をFIAT4500で実行し，A4500のPCIe・センサー検査を行った（絶対起動パス未確認）．Windowsデバイスマネージャーによる認識診断も実践．CrystalDiskInfo／MarkはPIT・BENCH等で実機使用済み．G:への原本移行・USB追加配備は未報告であり，ライセンス条件は従来どおり維持する．[A4500受入検査](../FIAT4500/A4500Acceptance.html)．

## 2027-01-02｜Garage独自GPU検査ツール

[GCTT](GCTT.html)をTOOLS-01追加配備対象とする（使用者指定）．GPU一覧・監視ログ・個別CUDA転送検査をPowerShellで実施．GPU-Z本体・CUDA Toolkit・Pythonを同梱しない．実USB配備・配布版実行未確認．
