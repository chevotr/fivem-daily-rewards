# FiveM Daily Rewards

A framework-free daily points ledger for FiveM with UTC reset boundaries and persistent server storage.

## Requirements and installation

1. Copy this directory to `resources/[orbit]/fivem-daily-rewards` on a FiveM server.
2. Add `ensure fivem-daily-rewards` to `server.cfg`.
3. Set `dailyPoints` in `config.lua` to an integer between 1 and 1,000,000.
4. Join the server and run `/dailyreward` twice. The second attempt should display the existing balance without awarding points again.

The server determines the award and associates the balance with the player’s Rockstar license identifier. A new claim becomes available at midnight UTC. Balance and last claim day share one server-side resource KVP record. Keep the resource name and server data directory consistent across restarts. The balance is internal points, with no economy integration or redemption system.

## Integration check

Check duplicate claims, separate players, a reconnect, a server restart, and a claim after the UTC day changes. Confirm persistence using the same resource name and data directory.

## Verification

Lua 5.4 checks covered first and duplicate claims, UTC rollover, clock rollback, individual player balances, reload against mocked storage, and corrupt records. Live FXServer command handling and KVP persistence across server restarts were not tested.

## License

[MIT](LICENSE)
