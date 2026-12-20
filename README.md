# Terraform + Docker + Node-RED

## プロジェクト概要

TerraformとDockerを使用したNode-REDのコンテナ構築プロジェクトです。

Terraform Docker Providerを通じてDocker Engineと連携し、Node-REDのDockerイメージの取得、コンテナの作成・管理、ポート設定を行います。

Infrastructure as Code（IaC）を活用し、インフラ構成をコードで管理しています。

---

## Project Architecture

```text
macOS
  |
  v
Terraform
  |
  v
Docker Provider
  |
  v
Docker Engine
  |
  v
Node-RED Image
  |
  v
Node-RED Container
  |
  v
localhost:1880
```

## Infrastructure Configuration

| Component | Configuration |
|---|---|
| Provider | kreuzwerker/docker |
| Docker Image | nodered/node-red:latest |
| Container Name | my-apple |
| Internal Port | 1880 |
| External Port | 1880 |
| Restart Policy | unless-stopped |

## Docker Socket Configuration

The Docker socket allows Terraform's Docker Provider to communicate with Docker Engine.

### macOS Docker Desktop

```text
unix:///Users/your-username/.docker/run/docker.sock
```

### Linux Docker Engine

```text
unix:///var/run/docker.sock
```

### Detect the Current Docker Socket

```bash
docker context inspect "$(docker context show)" \
  --format '{{.Endpoints.docker.Host}}'
```

## Project Structure

```text
docker-provider/
│
├── .github/
│   └── workflows/
│       └── workflow.yml       # GitHub Actions workflow
│
├── .gitignore                 # Excludes unnecessary files
├── .terraform/                # Terraform provider files (local only)
├── .terraform.lock.hcl        # Provider version lock
├── main.tf                    # Terraform configuration
├── README.md                  # Project documentation
├── terraform.tfstate          # Terraform state (local only)
└── terraform.tfstate.backup   # State backup (local only)
```

**Note:**
- `.terraform/` is excluded from Git.
- Terraform state files are excluded for security reasons.
- `.terraform.lock.hcl` is committed to version control.

## Security Considerations

- Keep Docker Engine and Terraform providers updated.
- Restrict access to the Docker socket.
- Never upload Terraform state files or sensitive credentials to GitHub.
- Use `.gitignore` to exclude sensitive files.
- Enable authentication before exposing Node-RED externally.

## Access Node-RED

Open the application in your browser:

http://localhost:1880
