# Simulate docs for coding agents

## Summary

This sample shows how to use Dev Proxy to simulate documentation that coding agents read when they write code. Use it to see how agents like GitHub Copilot and Claude Code use your docs before you publish them, test changes to your docs and `llms.txt`, or demo agents working with an API whose docs aren't public yet.

![GitHub Copilot CLI answering a question using docs simulated by Dev Proxy](assets/screenshot.png)

## Compatibility

![Dev Proxy v4.1.0](https://aka.ms/devproxy/badge/v4.1.0)

## Contributors

- [Waldek Mastykarz](https://github.com/waldekmastykarz)

## Version history

Version|Date|Comments
-------|----|--------
1.1|December 9, 2026|Updated to Dev Proxy v4.1.0
1.0|December 4, 2026|Initial release

## Minimal path to awesome

- Clone this repository (or [download this solution as a .ZIP file](https://pnp.github.io/download-partial/?url=https://github.com/pnp/proxy-samples/tree/main/samples/simulate-docs-coding-agents) then unzip it)
- From the sample folder, start Dev Proxy: `devproxy`
- Verify that Dev Proxy serves the docs: `curl -ikx http://127.0.0.1:8000 https://docs.contoso.com/llms.txt`
- Start your coding agent from the sample folder with its traffic routed through Dev Proxy, as described in [Configure your coding agent](#configure-your-coding-agent)
- Ask the agent one of the [sample prompts](#sample-prompts)

### Configure your coding agent

Coding agents fetch web pages using their own tools, so you need to route each agent's traffic through Dev Proxy and make it trust the Dev Proxy root certificate. Dev Proxy intercepts only requests to `https://docs.contoso.com/*` and passes all other traffic, such as requests to language models, through unchanged.

Dev Proxy trusts its root certificate in your operating system's certificate store the first time you start it. GitHub Copilot and VS Code read that store. Claude Code works best when you also pass the certificate explicitly. To export the certificate in the PEM format to `dev-proxy-ca.pem`:

- Dev Proxy v4.1.0 and later: `devproxy cert export`
- Earlier versions, using OpenSSL:
  - macOS: `openssl pkcs12 -in ~/Library/Application\ Support/dev-proxy/rootCert.pfx -nokeys -passin pass: -out dev-proxy-ca.pem`
  - Linux: `openssl pkcs12 -in ~/.config/dev-proxy/rootCert.pfx -nokeys -passin pass: -out dev-proxy-ca.pem`
  - Windows: `openssl pkcs12 -in "$env:LOCALAPPDATA\Programs\Dev Proxy\rootCert.pfx" -nokeys -passin pass: -out dev-proxy-ca.pem`

#### GitHub Copilot CLI

Start Copilot CLI with the `HTTPS_PROXY` environment variable pointing to Dev Proxy:

```bash
HTTPS_PROXY=http://127.0.0.1:8000 copilot
```

On Windows, in PowerShell:

```powershell
$env:HTTPS_PROXY = "http://127.0.0.1:8000"; copilot
```

#### Claude Code CLI

Start Claude Code with the `HTTPS_PROXY` and `NODE_EXTRA_CA_CERTS` environment variables:

```bash
HTTPS_PROXY=http://127.0.0.1:8000 NODE_EXTRA_CA_CERTS=./dev-proxy-ca.pem claude
```

On Windows, in PowerShell:

```powershell
$env:HTTPS_PROXY = "http://127.0.0.1:8000"; $env:NODE_EXTRA_CA_CERTS = "./dev-proxy-ca.pem"; claude
```

> [!TIP]
> If Claude Code reports a `certificate signature failure`, your certificate store likely contains an older Dev Proxy root certificate with the same name. Remove the old certificate, or start Claude Code with `CLAUDE_CODE_CERT_STORE=bundled` so that it trusts only its bundled certificates and the certificate you pass in `NODE_EXTRA_CA_CERTS`.

#### GitHub Copilot in VS Code

The fetch tool in VS Code loads web pages in Chromium, which doesn't use the `http.proxy` setting. Instead, start VS Code with the `--proxy-server` argument. Close all VS Code windows first, because the argument applies only when VS Code starts:

```bash
code --proxy-server=http://127.0.0.1:8000 .
```

Chromium uses your operating system's certificate store, so VS Code trusts the Dev Proxy root certificate without extra configuration.

#### GitHub Copilot app

The GitHub Copilot app reads environment variables from your login shell when it starts. Add the `HTTPS_PROXY` environment variable to your shell profile, for example `~/.zshrc`, and restart the app:

```bash
export HTTPS_PROXY=http://127.0.0.1:8000
```

Then, open a session in the sample folder. When you're done, remove the variable from your shell profile and restart the app. Otherwise, the app can't connect to the internet when Dev Proxy isn't running.

### Sample prompts

The sample includes an `AGENTS.md` file (and a `CLAUDE.md` file that imports it for Claude Code) that tells the agent to read the Contoso Widgets API docs at `https://docs.contoso.com/llms.txt` before writing code. Try these prompts:

Prompt|What to look for
------|----------------
"Which request header carries the Contoso Widgets API key?"|The agent answers `Contoso-Api-Key`, not `Authorization`
"Write a Node.js script that prints the names of all widgets in my Contoso workspace"|The script pages through results using `pageToken` and `nextPageToken`
"Write a function that creates a Contoso widget"|The code sends the required `Idempotency-Key` header
"Add retry logic for throttled Contoso API requests"|The code waits for the number of milliseconds in the `Contoso-Retry-After-Ms` header

The Contoso Widgets API is fictitious and its docs contain details that agents can't guess, so you can tell whether the agent used the docs or relied on its training data.

## Features

This sample supports the following coding agents:

- GitHub Copilot CLI
- GitHub Copilot in Visual Studio Code
- GitHub Copilot app
- Anthropic Claude Code CLI

Using this sample you can:

- Simulate documentation that coding agents read using Dev Proxy's MockResponsePlugin
- Serve docs pages from Markdown files stored next to the Dev Proxy configuration
- Expose your docs through an `llms.txt` index that agents can use to discover pages
- Return `404 Not Found` for pages that don't exist, so you can see if agents request URLs that you didn't expect
- See in the Dev Proxy log which docs pages an agent reads
- Test how changes to your docs affect the code that agents write, before you publish them

### Simulated docs

The docs are stored as Markdown files in the `.devproxy/docs` folder. To change the docs, edit these files. Dev Proxy reloads the mocks automatically when you change the mocks file. To add a page, add a Markdown file and a mock for its URL in `.devproxy/docs-mocks.json`, before the catch-all `https://docs.contoso.com/*` mock.

URL|File
---|----
`https://docs.contoso.com/llms.txt`|`.devproxy/docs/llms.txt`
`https://docs.contoso.com/widgets/authentication.md`|`.devproxy/docs/widgets/authentication.md`
`https://docs.contoso.com/widgets/list-widgets.md`|`.devproxy/docs/widgets/list-widgets.md`
`https://docs.contoso.com/widgets/create-widget.md`|`.devproxy/docs/widgets/create-widget.md`
`https://docs.contoso.com/widgets/errors.md`|`.devproxy/docs/widgets/errors.md`

To simulate your own docs, replace the files in the `.devproxy/docs` folder, update the URLs in `.devproxy/docs-mocks.json` and `urlsToWatch` in `.devproxy/devproxyrc.json`, and update the docs URL in `AGENTS.md`.

## Help

We do not support samples, but this community is always willing to help, and we want to improve these samples. We use GitHub to track issues and make improvements to the sample. If you encounter any issues while using this sample, [report a bug](https://github.com/pnp/proxy-samples/issues/new?assignees=&labels=Needs%3A+Triage+%3Amag%3A%2Ctype%3Abug-suspected&template=bug-report.yml&sample=simulate-docs-coding-agents&authors=@waldekmastykarz&title=simulate-docs-coding-agents+-+).

For questions regarding Dev Proxy, [join the Microsoft 365 Platform Community Discord server](https://aka.ms/community/discord).

If you encounter any issues while using Dev Proxy, please [report a bug](https://aka.ms/devproxy/issue).

## Disclaimer

**THIS CODE IS PROVIDED *AS IS* WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING ANY IMPLIED WARRANTIES OF FITNESS FOR A PARTICULAR PURPOSE, MERCHANTABILITY, OR NON-INFRINGEMENT.**

![](https://m365-visitor-stats.azurewebsites.net/SamplesGallery/pnp-devproxy-simulate-docs-coding-agents)
