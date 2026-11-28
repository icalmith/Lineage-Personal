# Local play (macOS, Intel)

## Launch
1. Install Docker Desktop for Mac and start it.
2. In this folder: `./start.sh` (first build takes a few minutes). Logs: `./logs.sh`. Stop: `./stop.sh`.
3. The server listens on `127.0.0.1:2000` only. Character data lives in a Docker volume and survives `./stop.sh`.
4. Accounts are created automatically on first login (check `AutoCreateAccounts` in `config/server.properties`).

## Settings (edit `config/*.properties`, then `./stop.sh && ./start.sh`)
- `rates.properties`: `RateXp`/`RateXp52` = 10, `RateDropItems` = 10, `RateDropAdena` = 5.
- `pcommands.properties`: `CDKEnabled`, `CDKPolyId` (3784), `SpeedBuffSeconds` (7200).
- In-game: `-cdk` (toggle Death Knight polymorph + haste + brave), `-haste`, `-brave`. Free, any account.
- Speed = the game's own haste and brave. Faster than that needs a modified client (see below).

## Client (not provided; not tested)
- You must supply a Lineage 1 client that matches this server's protocol. See the upstream project: https://github.com/l1j-en/classic
- The client is Windows software. On an Intel Mac use a Windows VM (Parallels/VMware/VirtualBox) or Wine/CrossOver. Point its login at the Mac's IP; from a VM use the host address, and change the port binding in `docker-compose.local.yaml` from `127.0.0.1:2000` to `0.0.0.0:2000` only if you accept LAN exposure.

## Client-side limits
- Animation speed is set by the client's sprite data. The server cannot make the client animate faster than haste/brave; a "2.5x" CDK needs a modified client.

## Faster Crack Death Knight (optional, needs client support)
`db/optional/cdk_polymorph.sql` copies the original Death Knight (gfx 3784) to gfx 13784 with 2.5x faster action timing and a level-1 polymorph row. Apply it with:
`docker exec -i l1j-db-local mariadb -ul1j -pl1j l1jdb < db/optional/cdk_polymorph.sql`
Then set `CDKPolyId = 13784` and restart. Do this only if your client has gfx 13784 (a copy of 3784 with the same faster timing); otherwise leave the default 3784.
