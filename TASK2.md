# Task 2 - Automate Local Project Setup

## Objective

Automate the local Gitea setup process using a shell script so that Gitea can be checked, built from source, verified, and started locally without manually executing each setup command.

Docker was not used.

## Environment

- OS: Linux/WSL
- Git: 2.43.0
- Go: 1.27.0
- Node.js: 22.22.3
- pnpm: 11.22.0
- npm: 10.9.8
- GNU Make: 4.3

## Automation Script

The automation is implemented in:

`setup-local.sh`

The script performs the following tasks:

1. Verifies that it is running from the Gitea project root.
2. Checks that required tools are installed:
   - git
   - go
   - node
   - pnpm
   - npm
   - make
   - ss
3. Displays the installed dependency versions.
4. Checks whether port 3000 is available.
5. Builds Gitea from source using `make build`.
6. Verifies that the Gitea binary exists and is executable.
7. Starts the Gitea web server.
8. Displays the local URL:
   `http://localhost:3000`

## Error Handling

The script uses Bash error handling with:

- `set -e`
- `set -u`
- `set -o pipefail`

It also performs explicit checks for:

- Incorrect project directory
- Missing required tools
- Port 3000 already being in use
- Failed Gitea build
- Missing Gitea binary
- Non-executable Gitea binary
- Failed Gitea startup

The script exits with a non-zero status when a required step fails.

## Path Handling

The script does not hard-code a user-specific path such as `/home/surya/...`.

It determines the project directory dynamically using:

`PROJECT_DIR="$(pwd)"`

The Gitea binary path is then constructed from this project directory.

## Verification and Testing

### Successful setup test

The script was executed from the Gitea project root and successfully:

- Detected the project directory.
- Verified all required tools.
- Displayed dependency versions.
- Confirmed port 3000 was available.
- Built Gitea from source.
- Verified the generated binary.
- Started the Gitea web server.
- Confirmed the application was available at:
  `http://localhost:3000`

### Port conflict test

A temporary Python HTTP server was started on port 3000 to simulate an occupied port.

The setup script correctly detected the conflict and stopped with:

`ERROR: Port 3000 is already in use.`

Gitea was not started while the port was occupied.

### Wrong directory test

The script was executed from the home directory instead of the Gitea project root.

The script correctly stopped with:

`ERROR: This script must be run from the Gitea project root.`

No build or server startup was attempted.

## Result

The local Gitea setup process was successfully automated using `setup-local.sh`.

The script builds Gitea from source and starts the local web server at:

`http://localhost:3000`

No Docker containers were used.

## Git Workflow

Task 2 changes are being developed on the branch:

`automate-local-setup`

Changes will be pushed only to the personal GitHub repository:

`YadavAbhishek03/gitea-local-setup`

No changes will be pushed to or proposed against the official Gitea repository.
