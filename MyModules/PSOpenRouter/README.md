# PSOpenRouter

A PowerShell module for interacting with the OpenRouter API.

## What's Included

- `Invoke-OpenRouterChat`: Sends a chat request to the OpenRouter API.

## Usage

`Invoke-OpenRouterChat` requires an OpenRouter API key. By default it reads
`$env:OPENROUTER_API_KEY`. Pass `-ApiKey` to override that value.

The default model is `openrouter/free`. Use `-Model` to select a different
OpenRouter model ID.

`-Prompt` accepts pipeline input. By default the function returns the generated
message content. Use `-PassThru` to return the complete OpenRouter API response.

```powershell
$env:OPENROUTER_API_KEY = '<your-api-key>'

# Uses the default model, openrouter/free
Invoke-OpenRouterChat -Prompt 'Summarize Keep a Changelog in one sentence.'

# Choose a model and return the full API response
Invoke-OpenRouterChat -Prompt 'Hello' -Model 'openrouter/free' -PassThru

# Pipeline input
'What is PowerShell?' | Invoke-OpenRouterChat
```

## Using Free OpenRouter Models

Check out the [OpenRouter free model collection](https://openrouter.ai/collections/free-models) to experiment with free models.
In the `-Model` parameter, paste in the model name from the site.
Example: `-Model poolside/laguna-s-2.1:free`

## Future Plans

- [ ] Add ability to work with other APIs, not just OpenRouter
- [ ] Add option to send multiple messages
- [ ] Explore the `"role"` parameter for chat requests
- [ ] Add `-OutFile` parameter for saving a response to a json file
