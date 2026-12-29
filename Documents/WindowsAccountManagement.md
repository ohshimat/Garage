---
layout: default
title: "Windowsでローカルアカウントを作る場合"
permalink: /Documents/WindowsAccountManagement.html
---

# Windowsでローカルアカウントを作る場合

Version 1.0｜2026-12-29｜Windows 11 Home実機での経験に基づく共通手順

## 1. 目的

研究機のユーザー管理を，Microsoftのオンラインサービスから区別して設計する．ユーザー名・プロファイルパス・権限を意図的に決定し，PowerShellによる整備と研究環境の移行を容易にする．

本手順は初期設定（OOBE）完了後のWindowsを対象とする．OOBE中にローカルアカウントを直接作成できることを保証するものではない．非公式のOOBE回避手順は採用しない．

## 2. アカウントの追加：GUIによる標準手順

既存の管理者アカウントでログインする．Windows 11の日本語画面を前提とする．画面表記はバージョンにより異なる場合がある．

1. Windowsキー＋Iで設定を開く．
2. 「アカウント」→「その他のユーザー」（または「他のユーザー」）を開く．
3. 「アカウントの追加」を選択する．
4. Microsoftアカウントの入力画面で「このユーザーのサインイン情報がありません」を選択する．
5. Microsoftアカウントの作成を促す画面で「Microsoftアカウントを持たないユーザーを追加する」を選択する．
6. ローカルユーザー名，固有のパスワード，必要なセキュリティの質問を設定し，「次へ」で作成する．
7. 作成したユーザーの「アカウントの種類の変更」を開く．日常利用は標準ユーザーを原則とし，整備・開発上必要なアカウントに限り管理者を選択する．
8. サインアウトして新しいユーザーで初回ログインする．この時点で通常，ユーザープロファイルが作成される．

**重要：Microsoftアカウントの入力や新規登録を促されても，ローカルアカウントを作る目的であれば，新しいオンラインアカウントを登録する必要はない．**

実機では，Microsoftアカウントの入力→新規作成の誘導→Microsoftアカウントを持たないユーザーの追加，という段階を経てローカルアカウントを作成した．この選択経路を覚えておくことが，意図しない関連付けを防ぐための実用的な知見である．

## 3. PowerShellによる確認

64ビットWindowsでは64ビット版PowerShellを用いる．次のコマンドは確認用であり，アカウントの変更・削除は行わない．

```powershell
whoami
$env:USERNAME
$env:USERPROFILE
Get-LocalUser | Select-Object Name, FullName, Enabled, PrincipalSource
Get-LocalGroupMember -SID S-1-5-32-544
Get-ChildItem C:\Users -Directory
```

| 確認項目 | 意味 |
|---|---|
| whoami | 現在の実行ユーザー |
| USERPROFILE | 実際のプロファイル絶対パス |
| Name / FullName | 内部ユーザー名 / フルネーム |
| PrincipalSource | Local，MicrosoftAccount等の認証元 |
| Enabled | アカウントの有効・無効 |
| Administrators（SID S-1-5-32-544） | 管理者グループへの所属 |

管理者グループ所属と，現在のプロセスがUACによって昇格されていることは別である．組込みAdministratorが一覧にあっても，有効とは限らない．アプリケーションが生成した専用ユーザーやシステム用ユーザーを不用意に削除・改名・昇格しない．

ユーザー名の例：`researchuser`．想定パス：`C:\Users\researchuser`．既存フォルダ・名前の競合等により異なる場合があるため，実測値を採用する．

## 4. Microsoftアカウントからの切替

既存ユーザーでログインし，「設定」→「アカウント」→「ユーザーの情報」からローカルアカウントへの切替リンクを選択する．本人確認後，ローカルユーザー情報を入力してサインアウト・再ログインする．

切替前に，別の有効な管理者でログインできること，ライセンス認証状態，デバイス暗号化と回復キーの所在，クラウド同期と必要なデータの保全を確認する．

Windowsへのサインイン方式の切替は，オンライン上のMicrosoftアカウント自体を削除する操作ではない．既存のOneDrive・Store・Office等のサインインや同期，デジタルライセンスの関連付け，回復キーの保管状態がすべて解除されると考えてはならない．個別に確認する．

## 5. ユーザー名とプロファイル名の違い

Microsoftアカウントで初期設定すると，表示名とは異なる短い内部ユーザー名・プロファイル名が生成される場合がある．

| 操作 | 内部ユーザー名 | プロファイルパス |
|---|---|---|
| Microsoftアカウントからローカルへ切替 | 指定名に変わる場合がある | 通常は既存パスを維持 |
| Rename-LocalUser | 変更 | 通常は既存パスを維持 |
| 新しいローカルユーザーの作成 | 指定名 | 初回ログインで新しいプロファイルを生成 |

既存ローカルユーザーの改名が必要な場合は，別の管理者から管理者として起動したPowerShellで実施できる．以下は架空のユーザー名による例であり，プロファイル名の変更手順ではない．

```powershell
Rename-LocalUser -Name "olduser" -NewName "olduser_backup"
```

**C:\Users配下のプロファイルフォルダをエクスプローラーで直接改名しない．** Windowsやアプリの参照先と不整合を生じる可能性がある．レジストリの手動変更による改名もGarageの標準手順には採用しない．

## 6. プロファイルパスまで整理したい場合

研究環境構築前であれば，新しいローカルユーザーを作る方法を優先する．

1. 別の有効な管理者アカウントでログイン・操作できることを確認する．旧アカウントはサインアウトする．
2. 旧アカウントに必要なファイル，設定，認証情報，暗号化されたファイルや回復情報，クラウド未同期データがないか確認し，必要なものを安全な別媒体に保全する．
3. 旧アカウント名が新規作成したい名前と重複する場合は，旧ローカルアカウントを一時改名する．旧データが不要と確認できた場合は，先に削除する方法もある．
4. 第2節の手順で新規ユーザーを作成し，ログイン・権限・プロファイルパスを確認する．新規アカウントは別のSIDを持ち，アクセス権や設定が自動的に継承されるわけではない．
5. 必要なデータ・設定を移行し，正常動作を確認してから旧アカウントを削除する．設定→アカウント→その他のユーザーの削除は，ローカルのアカウントとデータを失う操作である．対象と保全状況を必ず照合する．
6. C:\Usersの状態を確認する．残存フォルダがあっても，別ユーザーが使用するプロファイルを誤って削除しないよう，手動削除は一旦保留する．

## 7. 研究基盤のアカウント設計

| 管理対象 | 方針 |
|---|---|
| Windowsサインイン | 機体内で独立した利用者管理を基本とする選択肢 |
| Microsoft個人用アカウント | 必要なサービスで個別に利用 |
| 組織の職場・学校アカウント | 個人用と区別し，組織の管理・利用規則を尊重 |
| 管理者権限 | 必要な整備作業に限定して付与し，標準ユーザーと区別 |
| OSライセンス | 認証状態・再認証手段を確認 |
| デバイス暗号化 | 有効状態・回復キー保全を確認．ローカルへの切替で暗号化が解除されたとはみなさない |
| OneDrive・Windows Backup | 意図した同期・バックアップ範囲を確認 |
| AI専用実行ユーザー | 用途・権限を確認し，不用意な変更を避ける |
| スクリプト | ユーザー名やドライブ文字への固定依存を最小化 |
| 研究資産 | 利用者プロファイルと独立した共有・保全領域を設計 |

同じユーザー名を複数PCに採用しても，各機体のSID・パスワード・アクセス権が同じになるわけではない．PowerShellでは用途に応じて環境変数や既知フォルダを使う．

```powershell
Join-Path $env:USERPROFILE "Documents"
[Environment]::GetFolderPath("MyDocuments")
```

前者はプロファイル直下のパスを組み立てる例，後者はWindowsが認識しているDocumentsフォルダを取得する例．OneDrive等でリダイレクトされている場合，両者は一致しないことがある．

## 8. FIAT4500での実機確認（2026-12-29）

- Windows 11 Homeの初期設定時に個人用Microsoftアカウントを利用．表示名と異なる短い内部ユーザー名・プロファイルパスを確認した．
- 初期設定後の[SBK-01](../Tools/SBK-01.html)を作成・対応範囲で検証した後，研究開発用ローカルアカウントを新規作成．ログイン，Localの表示，管理者グループ所属，対応するプロファイルフォルダの存在を確認した．
- 初期登録アカウントをローカルへ切り替え，指定した内部ユーザー名・管理者権限・ログインを確認．プロファイルパスは旧名のままであった．
- 研究開発用の別管理者を維持した状態で旧アカウントを削除した（使用者報告）．代替アカウントの再作成後のログイン・権限・パスおよび旧フォルダの消去は本版では未確認．
- ChatGPT導入後にCodex用の2つのローカル実行ユーザーを確認した．個別のアクセス制御・通信範囲は未検証．

SBK-01の保存状態は変更前の状態として維持する．アカウント構成の変更を後続のバックアップ世代で記録する．ライセンス認証・更新・暗号化・回復キー等の残確認は[System Backup SOP](SystemBackupSOP.html)に従う．個人の実ユーザー名，メールアドレス，パスワード，SID，回復キー等は公開しない．

## 9. UX設計上の教訓

ローカルアカウントを望む利用者がオンラインアカウントへの誘導を繰り返し断る必要があったことは，実機操作で得られた知見である．Garageの設計上は，選択肢を用意することに加え，選択肢への到達可能性，操作負担，関連付けによる影響の明示を重視する．ダークパターンと共通する誘導・操作負担への懸念はUX上の評価であり，法的な違法性や設計者の意図を断定するものではない．

## 10. 参照資料（2026-12-29確認）

- [Microsoft Support：Windowsでユーザーアカウントを管理する](https://support.microsoft.com/ja-jp/windows/security/identity-signin/manage-user-accounts-in-windows)
- [Microsoft Support：ローカルアカウントとMicrosoftアカウントの切替](https://support.microsoft.com/ja-jp/accounts-billing/manage/change-from-a-local-account-to-a-microsoft-account-in-windows)
- [Microsoft Learn：Rename-LocalUser](https://learn.microsoft.com/ja-jp/powershell/module/microsoft.powershell.localaccounts/rename-localuser?view=powershell-5.1)
- [Microsoft Support：Windowsのデバイス暗号化（英語）](https://support.microsoft.com/en-us/windows/security/encryption/device-encryption-in-windows)
- [Microsoft Support：Windowsのライセンス認証](https://support.microsoft.com/ja-jp/windows/activation/activate-windows)
- [Microsoft Support：Windowsバックアップ](https://support.microsoft.com/ja-jp/windows/experience/backup-recovery/back-up-and-restore-with-windows-backup)

関連：[System Backup SOP](SystemBackupSOP.html) ／ [System Migration SOP](SystemMigrationSOP.html) ／ [FIAT4500整備手帳](../FIAT4500/MaintenanceLog.html)

更新日：2026-12-29．
