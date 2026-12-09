# 画像QRリーダー

スマホに保存した写真やスクリーンショットから、QRコードを読み取るアプリです。

- 1枚に複数のQRがあっても全部読み取り、画像の上に位置を枠で示します
- 日本語のQR（UTF-8 / Shift_JIS）に対応しています
- 見つからないときは「もう一度くわしく探す」で、画像を細かく区切って小さく写ったQRを探します
- 画像は端末の中だけで処理され、どこにも送信されません

## Web版

`index.html` 1ファイルで動きます（読み取りライブラリ jsQR を埋め込み済み）。

編集するのは `src.html` です。編集後に次のコマンドで `index.html` を作り直します。

```sh
sh build_web.sh
```

## Android版

`android/` にあります。WebView で `index.html` を表示するアプリで、ほかのアプリの「共有」から画像を受け取れます。

ビルド時に `../index.html` が自動で assets にコピーされます。

```sh
cd android
gradle assembleDebug
```

## ライセンス

読み取りには [jsQR](https://github.com/cozmo/jsQR)（Apache License 2.0）を使っています（`vendor/jsQR.js`）。
