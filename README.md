# Infrastructure Stack

This repository provides a modular infrastructure stack for managing essential self-hosted services using Docker Compose. Each service (e.g. Watchtower, Portainer, Vaultwarden) is defined in its own isolated `docker-compose.yml` file and connected via a shared Docker network.

---

## 📁 Folder Structure

```
infra/
├── docker/
│   ├── watchtower/
│   │   └── docker-compose.yml
│   ├── portainer/
│   │   └── docker-compose.yml
│   └── vaultwarden/
│       └── docker-compose.yml
└── infra-runner.ps1
```

---

## 🧩 Services Overview

### 🕵️ Watchtower
Monitors running containers and automatically pulls and updates images if newer versions are available. Ideal for tracking updates from GitHub Container Registry or Docker Hub.

### 🛠️ Portainer
Provides a user-friendly web UI for managing your Docker environment, including volumes, networks, containers, images, and stacks.

### 🔐 Vaultwarden
A lightweight, self-hosted password manager compatible with Bitwarden clients. Great for storing and managing sensitive credentials locally.

---

## ⚙️ How to Use

### 1. Prerequisites
Ensure you have:

- Docker installed
- Docker Compose v2
- PowerShell (Core or Windows)

### 2. Shared Network

The following external network must exist:

```
    docker network create infra_net
```

This allows all services to interconnect and communicate securely.

### 3. Running Services

Use the provided PowerShell script to selectively spin up services:

```
    ./infra-runner.ps1 -include watchtower portainer vaultwarden
```

💡 Omit any services you don't want to start:

```
    ./infra-runner.ps1 -include portainer vaultwarden
```

The script dynamically runs:

```
    docker compose -f docker/portainer/docker-compose.yml -f docker/watchtower/docker-compose.yml up -d
```

---

## 🔧 Customization

- Edit environment variables via `.env` files inside each service folder.
- Adjust volume paths and ports as needed.
- All services use the shared `infra_net` for seamless inter-container communication.

---

## 📦 Future Services

To add more services:

1. Create a folder in `docker/` and drop a `docker-compose.yml` in it.
2. Join `infra_net` in the Compose file.
3. Run with:

```
    ./infra-runner.ps1 -include <your-new-service>
```

---

## 📚 Documentation Links

- [Watchtower Docs](https://containrrr.dev/watchtower/)
- [Portainer Docs](https://docs.portainer.io/)
- [Vaultwarden Wiki](https://github.com/dani-garcia/vaultwarden/wiki)

---

## 🧼 Cleanup

To stop and remove containers:

```
    docker compose -f docker/<service>/docker-compose.yml down
```

To prune unused images and networks:

```
    docker system prune -a
```

---

## ✨ Contributions

Pull requests welcome if you'd like to add other infrastructure services like:

- Nginx Proxy Manager
- Uptime Kuma
- Netdata
- Homer Dashboard

---

## 🧠 License

MIT License. Use at your own risk. Don’t forget to back up your Vaultwarden data!
