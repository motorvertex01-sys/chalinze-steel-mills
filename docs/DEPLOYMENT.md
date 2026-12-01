# Deployment setup

This repository supports Cloudflare Workers, Render, Namecheap cPanel with Node.js, and Docker-compatible servers. Pushes to `master` run the same validation checks first. Provider deployments run only after validation succeeds and the provider's required settings are present.

No configuration can guarantee deployment to every server: runtimes, storage, network access, and provider credentials differ. The workflows report missing settings and skip that provider rather than failing unrelated checks. If credentials are present but invalid, deployment fails visibly.

## What runs automatically

The workflow in `.github/workflows/validate-and-deploy.yml` runs `npm ci`, both TypeScript checks, the test suite, the production build, and a Docker image build on pushes and pull requests. On pushes to `master`, it also:

- Applies pending D1 migrations and deploys Cloudflare when `CLOUDFLARE_API_TOKEN` is configured.
- Updates an existing cPanel Node.js app when all `CPANEL_*` secrets are configured.
- Pulls the repository and rebuilds/restarts the container on a Docker server when all `DOCKER_*` secrets are configured.
- Allows a manual run from GitHub Actions on `master`.

The existing Render Blueprint deploys after GitHub checks pass. Connect the repository and `master` branch to Render, then supply `ADMIN_PASSWORD` through the Render dashboard for first-time setup.

## GitHub repository secrets

Add secrets in **GitHub → repository → Settings → Secrets and variables → Actions**. Never commit passwords, private keys, Cloudflare tokens, or `.env` files.

### Cloudflare Workers

For Cloudflare Workers Builds, use these project settings:

| Setting | Value |
| --- | --- |
| Root directory | `/` |
| Build command | `npm run build` |
| Deploy command | `npx wrangler deploy` |
| Build variables | None required; `.node-version` pins Node.js to `22.23.4` |

The Workers Builds connection must deploy to the account configured in `wrangler.jsonc` (`4e18d12872606a1eb2e4e89c6391be8d`). If deployment reports an `account_id` mismatch, reconnect or authorize Workers Builds with an identity that can deploy to this account; do not change the configured account ID unless intentionally moving the Worker and its D1 data. Keep any API token in Cloudflare's protected connection settings, not in the repository or chat.

`wrangler.jsonc` already provides the Worker variable `ADMIN_EMAIL`. Worker variables/secrets are separate from build variables. If the destination D1 database has no administrator yet, set the `ADMIN_PASSWORD` Worker secret securely with `npx wrangler secret put ADMIN_PASSWORD`; it is only needed to bootstrap the first admin. Do not add it as a build variable. This repository configures the top-level production Worker only; a separate Preview or staging environment needs its own Worker and correctly scoped resources before enabling deployment there.

For the GitHub Actions deployment, add `CLOUDFLARE_API_TOKEN` with permission to deploy Workers and apply D1 migrations in the account configured in `wrangler.jsonc`. The account ID and D1 database ID in that file must belong to the same account. If moving to another account, create and verify its D1 database first, then update both IDs before enabling this deployment.

If the token is absent, Cloudflare deployment is skipped with a workflow notice. If it is present but lacks permissions or the configured resources do not exist, the job fails so the problem is visible.

### Namecheap cPanel Node.js

Use cPanel's **Setup Node.js App** with Node.js 22.x, a persistent `DATA_DIRECTORY` outside `public_html`, and the repository cloned into the configured application root. The clone's `origin` must point to this repository and its `master` branch. Enable SSH access and configure the app to restart through cPanel/Passenger.

Add all of these repository secrets:

| Secret | Value |
| --- | --- |
| `CPANEL_SSH_HOST` | SSH hostname only |
| `CPANEL_SSH_PORT` | SSH port, usually `22` |
| `CPANEL_SSH_USER` | cPanel SSH username |
| `CPANEL_SSH_PRIVATE_KEY` | Private key that can log in to the cPanel account |
| `CPANEL_SSH_KNOWN_HOSTS` | Verified SSH host-key line(s) for this host and port |
| `CPANEL_APP_DIR` | Absolute server path of the cloned application |
| `CPANEL_NODE_ACTIVATE` | Activation script path shown by cPanel's Node.js App setup |

The workflow fast-forwards the clone, sources the cPanel-provided Node.js 22 activation script, runs `npm ci` and `npm run build`, then touches Passenger's `tmp/restart.txt`. Configure the server's Git access separately if the repository is private. Verify the SSH host key fingerprint with the hosting provider before saving it; do not disable host-key checking.

Set `ADMIN_EMAIL` and a unique `ADMIN_PASSWORD` of 14–200 characters in cPanel only for initial administrator creation. Remove `ADMIN_PASSWORD` after first sign-in. Keep the SQLite database and uploads in persistent storage; a new Node/SQLite installation does not automatically contain Cloudflare D1 data.

### Docker-compatible VPS or server

Install Docker Engine and Docker Compose v2.17 or later, clone this repository into a stable application directory, and create a private `.env` file there. The compose file stores SQLite data in a named persistent volume and publishes the app on `APP_PORT` (default `4173`). Set `ADMIN_EMAIL` and a strong `ADMIN_PASSWORD` in `.env` for first-time admin creation; remove the password after sign-in.

Add all of these repository secrets:

| Secret | Value |
| --- | --- |
| `DOCKER_SSH_HOST` | SSH hostname only |
| `DOCKER_SSH_PORT` | SSH port, usually `22` |
| `DOCKER_SSH_USER` | Server SSH username permitted to run Docker Compose |
| `DOCKER_SSH_PRIVATE_KEY` | Private key that can log in to the server |
| `DOCKER_SSH_KNOWN_HOSTS` | Verified SSH host-key line(s) for this host and port |
| `DOCKER_APP_DIR` | Absolute server path of the cloned application |

The workflow fast-forwards the clone, rebuilds the container, waits for its `/healthz` check to pass, and leaves the named data volume intact. For a private repository, configure GitHub read access on the server's clone separately. Keep the application directory and `.env` private.

To start the container manually after setting the initial environment:

```sh
docker compose up --build --detach
docker compose ps
```

Check `http://SERVER:APP_PORT/healthz` and configure HTTPS through a trusted reverse proxy before using the admin panel.

## Any other Node.js host

Use Node.js 22.x, then run:

```sh
npm ci
npm run build
npm start
```

Set `NODE_ENV=production`, the provider-assigned `PORT`, and a persistent writable `DATA_DIRECTORY`. A fresh SQLite database needs valid `ADMIN_EMAIL` and `ADMIN_PASSWORD` values for initial administrator setup; the password must be removed after first sign-in. Keep SQLite and uploads on durable storage, and run only one application instance against a local SQLite database.

To automate another SSH-accessible Node host, adapt the cPanel workflow's fast-forward, build, and restart steps to that provider's process manager. Do not copy Windows `node_modules` to Linux hosts.

## Data and production safety

The Cloudflare Worker uses D1; the Node.js and Docker versions use local SQLite and filesystem storage. Deploying a fresh copy does not migrate production content, admin accounts, uploaded media, or private documents between those stores. Back up, migrate, and verify data on the destination before changing production DNS. Keep the current production host available for rollback until the new deployment passes `/healthz`, sign-in, content, and media checks.
