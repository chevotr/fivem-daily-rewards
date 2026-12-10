<div align="center">

# 🎁 FiveM Daily Rewards

**Orbit Studios**

A framework-free daily points ledger for FiveM with UTC reset boundaries and persistent server storage.

![FiveM](https://img.shields.io/badge/FiveM-F40552?style=for-the-badge&logo=fivem&logoColor=white) ![Lua](https://img.shields.io/badge/Lua-303B99?style=for-the-badge&logo=lua&logoColor=white) ![Server KVP](https://img.shields.io/badge/Server%20KVP-176D65?style=for-the-badge) [![License: MIT](https://img.shields.io/badge/License%3A%20MIT-2D794C?style=for-the-badge)](LICENSE)

</div>

---

## 📦 Requirements and installation

1. Copy this directory to `resources/[orbit]/fivem-daily-rewards` on a FiveM server.
2. Add `ensure fivem-daily-rewards` to `server.cfg`.
3. Set `dailyPoints` in `config.lua` to an integer between 1 and 1,000,000.
4. Join the server and run `/dailyreward` twice. The second attempt should display the existing balance without awarding points again.

The server determines the award and associates the balance with the player’s Rockstar license identifier. A new claim becomes available at midnight UTC. Balance and last claim day share one server-side resource KVP record. Keep the resource name and server data directory consistent across restarts. The balance is internal points, with no economy integration or redemption system.

## 🧪 Integration check

Check duplicate claims, separate players, a reconnect, a server restart, and a claim after the UTC day changes. Confirm persistence using the same resource name and data directory.

## ✅ Verification

Lua 5.4 checks covered first and duplicate claims, UTC rollover, clock rollback, individual player balances, reload against mocked storage, and corrupt records. Live FXServer command handling and KVP persistence across server restarts were not tested.

## 📜 License

[MIT](LICENSE)

---

<div align="center">

[CHEVO on GitHub](https://github.com/chevotr) · [CHEVO Portfolio](https://github.com/chevotr/chevo-portfolio) · [Orbit Studios](https://github.com/chevotr/orbit-studios-website)

</div>
