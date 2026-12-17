# CLAUDE.md

DiRT Rally 2.0 のウィンドウを全画面に合わせて起動する PowerShell のツール。

- 作業の進め方は app-dev-workflow スキルに従う。ここにはこのリポジトリ固有のことだけを書く
- `triple-screen.ps1` は BOM 付き UTF-8 で保存する（Windows PowerShell で日本語が化けるため）
- 表示する文は日本語と英語の両方を `$texts` に足す
- 試すときは `-Process` に代わりのプロセス名、`-Folder` に設定の写しを置いたフォルダ、`-Launch` に代わりに開くファイルを渡す
- コミットの作者は `kotaooka <115392256+kotaooka@users.noreply.github.com>`
- PC のユーザー名を含むパスは入れない
- README は英語（`README.md`）と日本語（`README.ja.md`）の内容をそろえる
- 版番号は `triple-screen.ps1` の `$version` だけに書く。`docs/releases/<版番号>.md` に説明を書き、版番号を上げて main にマージすると、GitHub Actions がリリースを作る
