# Arviva Space for Claude Code

Search and compare home and decor products, inspect exact variants, and prepare merchant-hosted checkout links using Cedari. This is a Claude Code plugin, separate from the ChatGPT package.

## Your own Cedari API key is required

**Every user must obtain and supply their own Cedari runtime API key. This public repository contains no API key and does not provide shared Cedari access.** Installing the plugin does not create a Cedari account or include API usage. Your key uses your own Cedari application and its permissions and usage allowance. Never use the plugin publisher's key.

## Install

```sh
claude plugin marketplace add vickyteke/arviva-space-claude
claude plugin install arviva-space@arviva-space-plugins
```

The install description states the personal API-key requirement. When you enable the plugin, Claude prompts for **Your Cedari API key** in its configuration dialog. The required field is marked sensitive. Enter the key only in that private dialog, never into a conversation.

## Set up your key

Get your own Cedari runtime API key from your Cedari workspace at https://app.cedari.ai. Search and comparisons need `catalog:read`; checkout creation needs `checkout:write`. Optional checkout and order follow-up require `checkout:read` and `orders:read`, respectively. A management/CLI session token is not a runtime key. Default CLI development keys with only `catalog:read` cannot create checkout.

Enter it in the plugin's private configuration dialog when prompted. Claude manages the sensitive value and supplies it directly to Cedari as the MCP authorization header. This plugin does not read credentials from environment variables or files, and contains no executable scripts or hooks. Use a current Claude Code version that supports plugin `userConfig`.

### Migrating from version 1.0.0

Version 1.0.1 replaces environment-variable authentication with a required, sensitive plugin configuration field. Existing users must enter their own key in the configuration dialog after updating. Exporting an environment variable is no longer sufficient. If your client does not support this prompt, update Claude Code before using this release.

For development, from this repository root:

```sh
claude --plugin-dir .
```

Or download and unzip the plugin source and run `claude --plugin-dir /absolute/path/to/arviva-space-claude` from your preferred working directory. Keep the plugin directory: Claude loads it on launch. This launch method does not permanently install the plugin or change your existing MCP configuration.

In Claude Code, open `/mcp`, approve the connection if prompted, and confirm the Arviva server connects. Then run:

```text
/arviva-space:shop Find three floor lamps under $300 USD and compare them.
```

The explicit command loads the Arviva shopping guidance. Merely enabling the MCP server does not load that command's instructions into every conversation.

## Verify and troubleshoot

```sh
claude plugin validate .
```

After connecting, ask for one product search to verify real access; this can consume Cedari search usage. Checkout creation should be tested only for an actual requested cart. The package validator checks the manifest, not live authentication or every MCP configuration field.

- Missing key or HTTP 401: update your private plugin configuration with a valid, unexpired runtime key, then reconnect. No browser OAuth sign-in is used.
- HTTP 403: verify the application and required key scopes in Cedari. Never work around scope restrictions with another credential.
- Connection missing: verify the directory contains both hidden paths `.claude-plugin/plugin.json` and `.mcp.json`, and inspect `/mcp` errors.
- A pre-existing connection to the same Cedari endpoint may take precedence. Inspect `/mcp` and use the intended account before shopping; do not overwrite other configurations blindly.
- Checkout requires buyer context unavailable to the client: use the merchant product page; never invent an IP address.

The developer endpoint exposes additional Cedari tools. The Arviva command guides shopping behavior; it is not a server-side tool allowlist. Key scopes and the host's tool permissions control access. Users pay externally on merchant websites. The connector does not expose Arviva's private mobile account data.

No backend deployment, bundled runtime, or npm installation is required.

Format references: [Claude Code plugins](https://code.claude.com/docs/en/plugins/manifest-reference) and [MCP configuration](https://code.claude.com/docs/en/mcp).

## Updates

```sh
claude plugin update arviva-space@arviva-space-plugins
```

## Support

Contact support@arviva.space or open an issue in this repository. Never include credentials in issues or debug logs.

## License and privacy

Licensed under the [MIT License](LICENSE). See the [Arviva Space privacy policy](https://www.arviva.space/privacy). Shopping requests and your authorization header are sent to Cedari at `https://app.cedari.ai/mcp`; the key is never included in the repository or shopping instructions.
