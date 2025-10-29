# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Plan-Driven Development (PDD) project that uses Docker containers to manage a SQLite database for storing development plans.

## Project Structure

- `docker-compose.yml`: Docker Compose configuration for SQLite service
- `container/`: Directory for container-related files
- `Makefile`: Database management commands
- `database/`: Volume mount for SQLite database files

## Development Commands

Go development (local):
- `make build`: Build Go application to bin/sdd
- `make run`: Run Go application
- `make test`: Run tests
- `make clean`: Remove build artifacts

Go development (containerized):
- `make go-init`: Start Go development container
- `make go-build`: Build Go application in container
- `make go-run`: Run Go application in container
- `make go-test`: Run tests in container
- `make go-shell`: Open shell in Go container

Database management via Makefile:
- `make db-init`: Start SQLite container
- `make db-reset`: Initialize database schema (creates plan table)
- `make db-shell`: Open interactive SQLite shell
- `make db-stop`: Stop and remove container
- `make db-clean`: Stop container and delete all data

Docker Compose commands:
- `docker-compose up -d`: Start services in background
- `docker-compose down`: Stop services
- `docker-compose build`: Build containers

## Database Schema

The project uses a simple plan table:
- `id`: TEXT (intended for UUID values)
- `plan`: TEXT (large text field for storing development plans)

## Development Workflow

Plan-Driven Development follows this workflow:
1. **Plan Creation**: Create development plan
2. **Review and Insert**: Review plan and insert into database
3. **Code Implementation**: Implement code based on plan
4. **Review**: Review implementation
5. **Commit**: Commit changes

## Architecture Notes

This is a Plan-Driven Development system where development plans are stored in a SQLite database and accessed via containerized services. The system focuses on managing and tracking development plans through structured database storage.