# Container Dependency Submission

Submit container image dependencies to the GitHub Dependency Graph using [Syft](https://github.com/anchore/syft) via the [anchore/sbom-action](https://github.com/anchore/sbom-action).

## Workflows

### 1. Submit Container Dependencies

Scans an existing container image and submits its dependencies to the GitHub Dependency Graph.

**Usage:**
1. Go to **Actions** → **Submit Container Dependencies**
2. Click **Run workflow**
3. Enter the image to scan (default: `nginx:latest`)
4. Click **Run workflow**

### 2. Build and Submit Dependencies

Builds a Docker image from this repository and submits its dependencies.

**Usage:**
1. Go to **Actions** → **Build and Submit Dependencies**
2. Click **Run workflow**
3. Optionally customize Dockerfile path and image tag
4. Click **Run workflow**

## Viewing Dependencies

After a successful workflow run, view the dependencies at:
- **Insights** → **Dependency graph** → **Dependencies**

Or via the API:
```bash
gh api /repos/OWNER/REPO/dependency-graph/sbom
```

## How It Works

1. The workflow uses [anchore/sbom-action](https://github.com/anchore/sbom-action) which runs Syft
2. Syft generates an SBOM (Software Bill of Materials) from the container image
3. The action submits the SBOM to GitHub's Dependency Submission API
4. Dependencies appear in the repository's Dependency Graph

## Requirements

- Repository must have **Dependency Graph** enabled (Settings → Code security and analysis)
- Workflows need `contents: write` permission to submit dependencies
