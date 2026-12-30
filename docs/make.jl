using Documenter
using AlpacaSDK

DocMeta.setdocmeta!(AlpacaSDK, :DocTestSetup, :(using AlpacaSDK); recursive = true)

makedocs(;
    modules  = [AlpacaSDK],
    sitename = "AlpacaSDK.jl",
    authors  = "Jeffrey Varner",
    repo     = "github.com/varnerlab/AlpacaSDK.jl.git",
    format   = Documenter.HTML(;
        prettyurls = get(ENV, "CI", "false") == "true",
        canonical  = "https://varnerlab.github.io/AlpacaSDK.jl",
        edit_link  = "main",
        assets     = String[],
        repolink   = "https://github.com/varnerlab/AlpacaSDK.jl",
    ),
    pages = [
        "Home"            => "index.md",
        "Getting Started" => "getting_started.md",
        "MCP server" => "mcp.md",
        "Endpoints"       => [
            "Account"                     => "endpoints/account.md",
            "Clock and calendars"         => "endpoints/calendar.md",
            "Assets and option contracts" => "endpoints/assets.md",
            "Orders and positions"        => "endpoints/orders.md",
            "Watchlists"                  => "endpoints/watchlists.md",
            "Stock data"                  => "endpoints/stocks.md",
            "Option data"                 => "endpoints/options.md",
            "Crypto data"                 => "endpoints/crypto.md",
            "News and other market data"  => "endpoints/news.md",
        ],
        "Reference"       => [
            "Client"           => "api/client.md",
            "Reading data"     => "api/reading.md",
            "Trading"          => "api/trading.md",
            "Streaming"        => "api/streaming.md",
            "Types and errors" => "api/types.md",
            "Legacy API"       => "api/legacy.md",
        ],
    ],
    checkdocs = :exports,
    warnonly  = [:missing_docs],
)

deploydocs(;
    repo         = "github.com/varnerlab/AlpacaSDK.jl.git",
    devbranch    = "main",
    push_preview = true,
)
