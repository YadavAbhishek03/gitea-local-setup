# Task 1 - Gitea Local Setup

## Objective

Set up and run the Gitea project locally from source without using Docker.

## Environment

- OS: Linux/WSL
- Go: 1.27.0
- Node.js: 22.22.3
- pnpm: 11.22.0
- GNU Make: 4.3
- Git: 2.43.0

## Steps Followed

1. Cloned the Gitea repository from GitHub.
2. Reviewed the README, development documentation, Makefile, go.mod, package.json, and repository structure.
3. Installed and verified the required development tools.
4. Ran `make deps` to install frontend and backend dependencies.
5. Built Gitea from source using `make build`.
6. Verified the generated Gitea binary using `./gitea --version`.
7. Started Gitea locally using `./gitea web`.
8. Opened `http://localhost:3000` in the browser and verified that the Gitea installation page loaded successfully.

## Project Structure

Some important directories and files identified:

- `cmd/` - command-related code
- `models/` - database and application models
- `modules/` - reusable application modules
- `routers/` - HTTP routing and request handling
- `services/` - service-level application logic
- `templates/` - UI templates
- `web_src/` - frontend source
- `tests/` - test-related code
- `docs/` - project documentation
- `go.mod` - Go module dependencies and project Go version/toolchain information
- `package.json` - frontend/tooling dependencies and scripts
- `Makefile` - project build and development commands
- `main.go` - main application entry point

## Build Verification

The project was successfully built from source.

Gitea version:

`1.28.0+dev-408-g9eb4a9afad`

Built with:

`go1.27.0`

Generated binary size:

`108 MB`

## Local Run Verification

Gitea was started without Docker using:

```bash
./gitea web
