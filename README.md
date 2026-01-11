# app

FLutterアプリケーションのリポジトリ。

各種言語やフレームワークのバージョン管理には`mise`を利用している。
通常のFlutterコマンド等でも動作可能だが、環境のブレを減らすために`mise`を利用することを推奨する。


## run
実行方法は次のとおり。
```bash
mise install
mise run:dev # stg-> mise run:stg, prd-> mise run:prd
```

## development
開発は各自のホストマシン内で行うものとする。
```bash
mise install
```
により環境を整理することが可能である。

インストール後には以下のコマンドで環境のチェックが可能。
```bash
flutter doctor
```

実行時には以下のコマンドで実行可能。
このオプションでは　`--dart-define flavor=dev` が付与される。
```bash
mise run:dev
```

miseのタスクを確認したい場合には[mise.toml](mise.toml)を直接参照するか、`mise tasks`コマンドで確認可能である。
