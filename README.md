# AlpacaSDK.jl

[![Docs](https://img.shields.io/badge/docs-dev-blue.svg)](https://varnerlab.github.io/AlpacaSDK.jl/dev/)
[![CI](https://github.com/varnerlab/AlpacaSDK.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/varnerlab/AlpacaSDK.jl/actions/workflows/CI.yml)
[![MIT License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

AlpacaSDK.jl is a Julia package for the trading and market data APIs of [Alpaca](https://alpaca.markets). With an Alpaca paper account, it reads market data and places orders with simulated money at real market prices.

Every Alpaca endpoint has a model type in this package. A model holds the settings of one request, and the call `api(client, model)` sends the request and returns the result as a `DataFrame`. The trading verbs `submit`, `cancel`, and `close` place and manage orders.

[AlpacaMarkets.jl](https://github.com/dm13450/AlpacaMarkets.jl) offers functions such as `stock_bars` and `get_orders` for market data and trading. AlpacaSDK uses endpoint models across these operations and also covers option chains, multi-leg orders and streaming data.

## Install

The package needs Julia 1.10 or later.

```julia
using Pkg
Pkg.add(url = "https://github.com/varnerlab/AlpacaSDK.jl.git")
```

If you previously installed this project as `Alpaca`, remove that dependency from your environment before adding `AlpacaSDK`. Update `using Alpaca` to `using AlpacaSDK` and change any `Alpaca.` prefixes to `AlpacaSDK.`. To keep the old import while migrating, pin the [pre-rename revision](https://github.com/varnerlab/AlpacaSDK.jl/tree/399a8545debadef96522bbaa8cc3eec6edcc7cb1) with `rev = "399a8545debadef96522bbaa8cc3eec6edcc7cb1"` in the URL-based install command.

## Quick start

Generate a pair of paper keys in the API Keys panel of the [Alpaca dashboard](https://app.alpaca.markets), and save them in `conf/apidata.toml` in your project folder. Add that file to your `.gitignore` file, so that git never commits your keys.

```toml
[Credentials]
endpoint = "https://paper-api.alpaca.markets/v2"
key      = "YOUR_PAPER_KEY_ID"
secret   = "YOUR_PAPER_SECRET_KEY"
```

Read the account and the daily bars of two stocks, then place a buy limit order far below the price of SPY and cancel it:

```julia
using AlpacaSDK
using Dates

client = load_client();     # reads conf/apidata.toml
account = api(client, MyAccountEndpointModel());

model = MyStockBarsEndpointModel(symbols = ["AAPL", "MSFT"], timeframe = "1Day",
    start = Date(2026, 11, 2), finish = Date(2026, 11, 20));
bars = api(client, model);

order = submit(client, MyEquityOrderModel(symbol = "SPY", side = "buy", qty = 1);
    type = "limit", limit_price = 500.0);
cancel(client, order);
```

## AI assistants

AlpacaSDK includes a Model Context Protocol (MCP) server with 74 tools for paper accounts only. Start by asking for the market clock and the latest SPY quote. Review each proposed write in your host before approving it.

See the [MCP setup guide](alpaca-mcp/README.md) for Claude Code, Codex and other stdio hosts.

## Using multiple SDKs

The Varnerlab SDKs deliberately use the same names for common operations. Each module defines its own `url` and `api` functions. When you use several SDKs together, `import` the modules and qualify each call so Julia knows which function to use.

This example builds two request URLs without sending either request. The FRED key is a placeholder. Keep URLs containing a real key private.

```julia
import AlpacaSDK, FredSDK

clock = AlpacaSDK.MyClockEndpointModel()
AlpacaSDK.url("https://paper-api.alpaca.markets/v2", clock)

series = FredSDK.MyFredSeriesEndpointModel(apikey = "example", series_id = "GDP")
FredSDK.url("https://api.stlouisfed.org", series)
```

## Documentation

The [documentation](https://varnerlab.github.io/AlpacaSDK.jl/dev/) has a Getting Started page and one page for each group of endpoints, with the fields, the result columns, and an example for every model:

- [Account](https://varnerlab.github.io/AlpacaSDK.jl/dev/endpoints/account/): the account, its settings, its activities, and its portfolio history.
- [Clock and calendars](https://varnerlab.github.io/AlpacaSDK.jl/dev/endpoints/calendar/): market hours and trading days.
- [Assets and option contracts](https://varnerlab.github.io/AlpacaSDK.jl/dev/endpoints/assets/): what the account can trade.
- [Orders and positions](https://varnerlab.github.io/AlpacaSDK.jl/dev/endpoints/orders/): stock, crypto, and option orders, including spreads and covered calls.
- [Watchlists](https://varnerlab.github.io/AlpacaSDK.jl/dev/endpoints/watchlists/).
- [Stock data](https://varnerlab.github.io/AlpacaSDK.jl/dev/endpoints/stocks/), [option data](https://varnerlab.github.io/AlpacaSDK.jl/dev/endpoints/options/), and [crypto data](https://varnerlab.github.io/AlpacaSDK.jl/dev/endpoints/crypto/): bars, quotes, trades, and snapshots.
- [News and other market data](https://varnerlab.github.io/AlpacaSDK.jl/dev/endpoints/news/): news, the screener, corporate actions, logos, and fixed income.

The functions of versions before 0.4.0, such as `get_account`, still work, and the [Legacy API](https://varnerlab.github.io/AlpacaSDK.jl/dev/api/legacy/) page lists the replacement for each one.

## License

[MIT](LICENSE). Copyright (c) 2026 Jeffrey D Varner. This package is not affiliated with Alpaca Securities LLC.

## Citation

Please cite the version of AlpacaSDK.jl you used. GitHub's **Cite this repository** menu provides a citation based on [CITATION.cff](CITATION.cff).

## Development

We used Claude to help implement the API client, write tests and draft documentation. A human maintainer reviewed the generated code. We used OpenAI Codex to help prepare the package for Julia's General registry and check the installation and tests.
