# Plan-Driven Development (PDD)

Plan-Driven Development (PDD) は、開発作業を計画ベースで管理するアプローチです。このプロジェクトでは、開発計画をSQLiteデータベースに保存し、Docker コンテナを使用して管理します。

## PDD とは

Plan-Driven Development は以下のワークフローに従います:

1. **計画作成 (Plan Creation)**: 実装する機能や修正の開発計画を作成
2. **レビューと保存 (Review and Insert)**: 計画をレビューし、データベースに保存
3. **実装 (Code Implementation)**: 計画に基づいてコードを実装
4. **レビュー (Review)**: 実装内容をレビュー
5. **コミット (Commit)**: 変更をコミット

この手法により、開発の意図と履歴を構造化されたデータベースで追跡できます。

## プロジェクト構成

```
.
├── docker-compose.yml    # Docker Compose設定
├── container/            # コンテナ関連ファイル
├── Makefile              # 開発・DB管理コマンド
├── database/             # SQLiteデータベース（ボリュームマウント）
├── bin/                  # ビルド成果物
└── main.go               # Goアプリケーション
```

## セットアップ

### 前提条件

- Docker
- Docker Compose
- Make
- Go (ローカル開発の場合)

### データベースの初期化

```bash
# SQLiteコンテナを起動
make db-init

# データベーススキーマを初期化
make db-reset
```

## 開発コマンド

### Go開発（ローカル）

```bash
make build    # アプリケーションをbin/sddにビルド
make run      # アプリケーションを実行
make test     # テストを実行
make clean    # ビルド成果物を削除
```

### Go開発（コンテナ）

```bash
make go-init    # Go開発コンテナを起動
make go-build   # コンテナ内でビルド
make go-run     # コンテナ内で実行
make go-test    # コンテナ内でテスト実行
make go-shell   # Goコンテナのシェルを開く
```

### データベース管理

```bash
make db-init     # SQLiteコンテナを起動
make db-reset    # データベーススキーマを初期化
make db-shell    # 対話型SQLiteシェルを開く
make db-stop     # コンテナを停止・削除
make db-clean    # コンテナを停止し、全データを削除
```

## データベーススキーマ

計画は `plan` テーブルに保存されます:

| カラム | 型   | 説明                           |
|--------|------|--------------------------------|
| id     | TEXT | 計画ID（UUID想定）             |
| plan   | TEXT | 開発計画の内容（大容量テキスト）|

## 使用例

### 計画の確認

```bash
# データベースシェルを開く
make db-shell

# 全計画を表示
SELECT * FROM plan;
```

### アプリケーションの実行

```bash
# ローカルでビルド・実行
make build
make run

# またはコンテナで実行
make go-run
```

## Docker Compose

サービスを直接制御する場合:

```bash
docker-compose up -d      # サービスをバックグラウンドで起動
docker-compose down       # サービスを停止
docker-compose build      # コンテナをビルド
docker-compose logs -f    # ログを表示
```

## ライセンス

このプロジェクトはPlan-Driven Developmentの実践例です。
