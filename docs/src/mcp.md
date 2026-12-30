# MCP server

AlpacaSDK includes a Model Context Protocol (MCP) server with 74 tools for paper accounts only. Start by asking for the market clock and the latest SPY quote. Review each proposed write in your host before approving it.

## Run from the installed package

Use AlpacaSDK version 0.5.1 or later. Follow [Getting started](getting_started.md) to prepare the credentials in `conf/apidata.toml`. Set `ALPACA_CREDENTIALS` to its absolute path in the host environment. Keep keys out of prompts and version control.

Configure your MCP host to start Julia with these arguments. Replace the absolute project path with your own.

```sh
julia --startup-file=no --project=/absolute/path/to/project -e 'import AlpacaSDK; AlpacaSDK.serve_mcp()'
```

The process waits for JSON-RPC on standard input. It can answer `tools/list` before credentials are available. Restart the process after changing the configuration file.

For a checkout, see the [server setup and examples](https://github.com/varnerlab/AlpacaSDK.jl/tree/main/alpaca-mcp). The repository includes configuration files for Claude Code and Codex.

```@docs
AlpacaSDK.serve_mcp
```
