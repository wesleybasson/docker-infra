# Watchtower Setup

Watchtower is used to monitor and automatically update Docker containers when their base image changes. This is particularly useful when pulling from a GitHub Container Registry (GHCR), ensuring containers are always up to date.

---

## ✅ Purpose

- Automatically checks for newer image versions on a schedule.
- Pulls and replaces running containers with the new version.
- Supports authenticated registries like GHCR.

---

## 🔐 Requirements

### 1. GitHub Container Registry Authentication

Before using `docker compose up -d` for the first time, you must authenticate to the GitHub Container Registry on your host. This will create the required Docker config file at `~/.docker/config.json`.

To authenticate:

```
echo $CR_PAT | docker login ghcr.io -u USERNAME --password-stdin
```
- Replace `USERNAME` with your GitHub username.
- Replace `$CR_PAT` with a GitHub Personal Access Token that has `read:packages` scope.
- This will create or update the `config.json` used later by Watchtower for secure pulls.

---

## ⚙️ Environment Variables

These are set in the `.env` file for the watchtower container:

```
WATCHTOWER_CLEANUP=true  
WATCHTOWER_POLL_INTERVAL=300  
DOCKER_CONFIG_BASE=/home/pi  
WATCHED_CONTAINERS=book_tracker_app portainer vaultwarden
```

**Notes:**
- `DOCKER_CONFIG_BASE` should point to your home directory or wherever `.docker/config.json` exists.
- `WATCHED_CONTAINERS` must be space-separated (not comma-separated).

---

## 🔁 Recommendations

- Label your containers with `com.centurylinklabs.watchtower.enable=true` if using label-based discovery.
- If only targeting containers by name, omit the label flag in `docker-compose.yml`.
- Run Watchtower on an **external Docker network** (e.g. `infra_net`) shared by all services for seamless communication.
- Mount `/var/run/docker.sock` to allow container inspection and management.

---

## 📄 Sample Volumes & Command Block

In your `watchtower/docker-compose.yml`:

Volumes:
```
- /var/run/docker.sock:/var/run/docker.sock  
- ${DOCKER_CONFIG_BASE}/.docker/config.json:/config.json:ro
```

Environment:
```
REGISTRY_AUTH_FILE: /config/config.json
```

Command:
```
command: --interval ${WATCHTOWER_POLL_INTERVAL} ${WATCHED_CONTAINERS}
```

---

## 🚑 Troubleshooting

- **Image Not Pulling?**
  Ensure `config.json` has the correct  GHCR credentials.
- **No Updates Detected?**
  Confirm your image tag (usually `:latest`) has been updated.
- **Invalid Containers?**
  Check `WATCHED_CONTAINERS` against the output of:
  ```
  docker ps --format '{{.Names}}'
  ```
- **Permission Errors?**
  Ensure Watchtower has read access to `config.json`.