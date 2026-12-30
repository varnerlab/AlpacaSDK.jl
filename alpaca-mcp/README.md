# Alpaca paper trading MCP server

AlpacaSDK v0.5.1 adds a Model Context Protocol (MCP) server with 74 tools for a paper account. The server checks the paper trading URL before it builds a client. This restriction applies to the MCP server. The SDK's existing Julia API is unchanged.

## Connect from a checkout

1. Run `julia --startup-file=no --project=. -e 'using Pkg; Pkg.instantiate()'` in the repository root.
2. Copy [the example](../conf/apidata.example.toml) to `conf/apidata.toml`. Supply a paper account key and secret. Keep `endpoint` set to `https://paper-api.alpaca.markets/v2`. To keep the file elsewhere, set `ALPACA_CREDENTIALS` to its absolute path. Keep the file out of Git.
3. Start Claude Code or Codex in the repository root. Review [the Claude configuration](../.mcp.json) or [the Codex configuration](../.codex/config.toml). Enable `alpaca`, keep approval prompts enabled, and check the tools with `/mcp`. Restart the server after changing credentials.

## Connect from a Julia project

For an environment with AlpacaSDK v0.5.1 or later, configure a stdio host to run the following command. Replace the project path and pass the credentials file path through `ALPACA_CREDENTIALS`.

```sh
julia --startup-file=no --project=/absolute/path/to/project -e 'import AlpacaSDK; AlpacaSDK.serve_mcp()'
```

## Start with a read

> Check the market clock and show the latest bid and ask for SPY. Leave the account unchanged.

Use `get_clock` and `get_latest_quotes` for this example. Use `tools/list` to inspect the available account, order, position, watchlist, stock, option, crypto and market data tools. Data access depends on the account's subscriptions. Narrow the time range or request fewer symbols if a result exceeds 300 rows.

**Paper orders change the simulated account.** Review the proposed order, symbol, side, quantity and price before approving any write. Configure approvals in the host. The server does not display a separate confirmation dialog. Never paste credentials into chat.

The server accepts newline-delimited JSON-RPC on stdin. With missing or invalid credentials, discovery and listing still work. Check the paper URL and credentials file if a tool reports a setup error.
