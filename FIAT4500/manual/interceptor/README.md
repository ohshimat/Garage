# FIAT4500 Interceptor Edition — original image archive

2027-01-02｜生成した映画ポスターの原本を無劣化保全する．転送経路の一括送信エラーを回避するため，PNGを12個のバイナリ片として格納．画像の再圧縮・編集は行っていない．

- Original: 1024 × 1536 px, RGB PNG, 3,566,510 bytes.
- SHA-256: `9e608133e8e36a837de57b75fe842fc90bf0de8a8602495279b23436285e3e09`
- [Manifest](manifest.json) records each part's byte count, Git blob hash and SHA-256.
- Local reconstruction: `python restore.py` after cloning/downloading the whole directory. Existing different PNG files are not overwritten.
- Browser: [Interceptor Edition](../../Interceptor.html) reconstructs the original and verifies SHA-256 before displaying it and enabling PNG save.

公開対象は生成ポスターのみ．参照写真の原本は含めない．架空の世界観を描くコンセプトアートであり，実機の写真や構成仕様ではない．

## 再利用手順

[Binary Asset Transfer SOP](../../../Documents/BinaryAssetTransferSOP.md) ／ [汎用分割・復元スクリプト](../../../Documents/scripts/binary_archive.py)．2027-01-02，原本を用いたローカル分割・再構成・全バイト比較，破損検出・競合拒否に成功．既存公開アーカイブの12片のハッシュと一致．実ブラウザ表示・登録先から実バイトを取得した復元は未確認．
