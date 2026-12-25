# ponkore/homebrew-tap

[syake](https://github.com/ponkore/syake-editor)（ターミナルで動く、軽い emacs 風のテキストエディタ）を [Homebrew](https://brew.sh/) でインストールするための tap です。macOS（Apple Silicon）と Linux（x86_64、arm64）で使えます。

```sh
brew install ponkore/tap/syake
```

更新するときは、保存してから次を実行します。

```sh
brew upgrade syake
syake kill-all      # 古いバックエンドを止めます
```

formula は syake の [Release](https://github.com/ponkore/syake-editor/releases) の書庫を置くだけで、ビルドはしません。新しい版は、ワークフローが 1 日 1 回調べ、インストールして動くことを確かめてから反映します。
