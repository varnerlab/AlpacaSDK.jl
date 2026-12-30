const PAPER_ENDPOINT = "https://paper-api.alpaca.markets/v2"

# Keep discovery available even if the user has not configured a paper account.
# Read the file once and construct the client from the validated values only.
function load_server_configuration(path::String)::Dict{String,Any}
    config = try
        TOML.parsefile(path)
    catch
        return Dict("setup_error" => "Set ALPACA_CREDENTIALS to a readable TOML file with paper credentials.")
    end
    credentials = get(config, "Credentials", nothing)
    if !(credentials isa AbstractDict) ||
            !all(k -> get(credentials, k, nothing) isa String && !isempty(strip(credentials[k])),
                 ("endpoint", "key", "secret"))
        return Dict("setup_error" => "Provide endpoint, key and secret in the [Credentials] table.")
    end
    if rstrip(credentials["endpoint"], '/') != PAPER_ENDPOINT
        return Dict("setup_error" => "Only paper trading is supported. Set endpoint to $PAPER_ENDPOINT.")
    end
    key, secret = credentials["key"], credentials["secret"]
    if key == "YOUR_PAPER_KEY_ID" || secret == "YOUR_PAPER_SECRET_KEY"
        return Dict("setup_error" => "Replace both example values with credentials for a paper account.")
    end
    client = AlpacaSDK.AlpacaClient(PAPER_ENDPOINT, AlpacaSDK.DEFAULT_DATA_URL, key, secret)
    return Dict{String,Any}("client" => client, "endpoint" => PAPER_ENDPOINT, "key" => key, "secret" => secret)
end
