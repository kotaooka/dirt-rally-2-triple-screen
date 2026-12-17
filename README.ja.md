# DiRT Rally 2.0 Triple Screen

[English](README.md) | 日本語

**DiRT Rally 2.0 を、並べた画面いっぱいに広げて起動するツールです。** Windows・Steam 版用です。NVIDIA Surround は使わず、ほかに入れるものもありません。

## 入れ方

1. [リリース](https://github.com/kotaooka/dirt-rally-2-triple-screen/releases/latest)から `DiRT-Rally-2.0-Triple-Screen-（版番号）.zip` をダウンロードする
2. 好きな場所に展開する。`.cmd` と `.ps1` は同じフォルダに置いておく
3. ゲームを一度も起動していないときは、一度起動して終了しておく

はじめて開くときに Windows の警告が出たら、「詳細情報」→「実行」を押します。

## 使い方

ゲームを終了した状態で、`DiRT Rally 2.0 Triple Screen.cmd` をダブルクリックします。Steam からゲームが起動し、ウィンドウが枠なしで全部の画面に広がります。黒い窓は、位置が合って 30 秒ほどたつか、ゲームを終えると、自動で閉じます。

ゲームがもう動いているときは、設定は変えず、ウィンドウだけを合わせます。

## ゲームの設定の変更

起動する前に、マイドキュメントの `My Games\DiRT Rally 2.0\hardwaresettings\hardware_settings_config.xml` で次の値を変えます。

- 解像度：全部の画面の合計（1920×1080 が3枚なら 5760×1080）
- フルスクリーン：オフ
- `eyefinity` の `force`：画面が3枚のときは `3x1`

はじめて変える前のファイルは、同じ場所に `hardware_settings_config.xml.before-triple-screen` として残します。元に戻すときは、ゲームを終了し、`hardware_settings_config.xml` を消して、このファイルの名前を `hardware_settings_config.xml` に変えます。

## 制限

- 全部の画面の高さがそろっていて、横一列に並んでいることを前提にしています
- 左右の画面は、正面の映像を横に広げた見え方になります。画面の角度に合わせた補正はできません

## ライセンス

[MIT License](LICENSE)。非公式のツールで、Codemasters・EA とは関係ありません。
