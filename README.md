# OpenMapTiles Style to tileserver-gl-site

[tileserver-gl-site](https://github.com/osmfj/tileserver-gl-site)のopenmaptilesスタイルをopenmaptilesプロジェクトから取得していじるためのレポジトリです。

以下をx86_64マシンで実行します。

```sh
git clone https://github.com/openmaptiles/openmaptiles.git
cd openmaptiles
./quickstart.sh
make download-fonts
make build-sprite
make build-style
tar zcf ../omt-style.tar.gz build/style
```

続いて、tileserver-gl-siteを管理しているマシンで以下のように実行します。実行には `yq`　コマンドが必要になります。

```sh
pnpm install
scp YOURSERVER:PATH/omt-style.tar.gz .
tar zxf omt-style.tar.gz
pnpm convert # create style.yml and layers/*.yml
pnpm migrate # tuneup style.yml and style-preview.yml
pnpm preview # preview style via charites serve
bash release.sh # copy files tileserver-gl-site
```

最後にtileserver-gl-siteで検証を行います。なお、`pnpm preview`時にはspriteが最新のものでないために表示がバグる事があるため、必ずtileserver-gl-siteで検証をします。

## migrateの大まかな処理内容

### sources.attributionの削除

attributionがMapLibreのスタイルではないので削除します。attributionはmbtilesなどから補完されるべきです。

### 北方領土及び竹島のスタイルの追加

北方領土及び竹島のスタイルをレイヤーの最後に追加します。

### 日本語を優先した文字の設定

`name`及び`name:en`を使っている部分を処理し、`name:laten`と`name:nonlaten`を使うようにします。
