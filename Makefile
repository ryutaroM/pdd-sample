.PHONY: db-init db-reset db-shell db-list db-stop db-clean build run test clean go-init go-build go-run go-test go-shell

# コンテナ起動とボリューム作成
db-init:
	@echo "Starting SQLite container..."
	docker-compose up -d sqlite
	@echo "Container started. Run 'make db-reset' to initialize tables."

# テーブル初期化
db-reset:
	@echo "Initializing database schema..."
	docker-compose exec sqlite sqlite3 /database/app.db \
		"DROP TABLE IF EXISTS plan; \
		 CREATE TABLE plan (id TEXT, plan TEXT);"
	@echo "Database initialized."

# 対話型シェル
db-shell:
	docker-compose exec sqlite sqlite3 /database/app.db

# planテーブル一覧取得
db-list:
	docker-compose exec sqlite sqlite3 /database/app.db "SELECT * FROM plan;"

# コンテナ停止
db-stop:
	docker-compose down

# データ含めて完全削除
db-clean: db-stop
	rm -rf $(PWD)/database

# Go development commands
build:
	go build -o bin/sdd .

run:
	go run .

test:
	go test ./...

clean:
	rm -rf bin/

# Containerized Go development commands
go-init:
	@echo "Starting Go development container..."
	docker-compose up -d go-dev
	@echo "Go development container started."

go-build:
	docker-compose exec go-dev go build -o bin/sdd .

go-run:
	docker-compose exec go-dev go run .

go-test:
	docker-compose exec go-dev go test ./...

go-shell:
	docker-compose exec go-dev sh