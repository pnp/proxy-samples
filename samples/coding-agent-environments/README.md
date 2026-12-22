# Setting up coding-agent environments to test APIs

## Summary

This sample contains setup recipes that install Dev Proxy in the environments where coding agents work: GitHub Copilot cloud agent, OpenAI Codex cloud, Claude Code cloud, and dev containers or GitHub Codespaces. It also contains a check that confirms the agent's requests reach Dev Proxy's mocks.

Coding agents run in ephemeral sandboxes that often restrict network access. When Dev Proxy simulates an API, the sandbox doesn't need access to the API's host. Only the hosts that install Dev Proxy need to be allowed.

![Verifying the Dev Proxy setup in a coding-agent environment](assets/screenshot.png)

## Compatibility

![Dev Proxy v4.2.0-beta.2](https://aka.ms/devproxy/badge/v4.2.0-beta.2)

## Contributors

- [Waldek Mastykarz](https://github.com/waldekmastykarz)

## Version history

Version|Date|Comments
-------|----|--------
1.0|December 22, 2026|Initial release

## Prerequisites

- [Dev Proxy](https://aka.ms/devproxy) v4.2.0-beta.2 or later. For v4.1, see [Dev Proxy versions before v4.2.0](#dev-proxy-versions-before-v420)
- A coding-agent environment or a dev container

## Minimal path to awesome

- Get the sample:
  - Download just this sample:

      ```bash
      npx gitload-cli https://github.com/pnp/proxy-samples/tree/main/samples/coding-agent-environments
      ```

    or

  - [Download as a .ZIP file](https://pnp.github.io/download-partial/?url=https://github.com/pnp/proxy-samples/tree/main/samples/coding-agent-environments) and unzip it, or
  - Clone this repository
- Copy the `.devproxy/agent-check` folder and `verify.sh` to the root of your repository
- Copy the setup for your environment to your repository or environment settings, as described in [Features](#features)
- In the environment, run `./verify.sh` from the repository root
- Observe `Dev Proxy is ready` in the output

## Features

Each recipe:

- Installs Dev Proxy from npm (`@devproxy/cli`). The package contains the native binary, so the only host to allow is `registry.npmjs.org`
- Pins the Dev Proxy beta (`@devproxy/cli@beta` and the dev container Feature's `"version": "beta"`), because `devproxy run` isn't in a stable release yet. After Dev Proxy v4.2.0 is released, remove `@beta` and the `version` option
- Doesn't change machine-wide state: Dev Proxy isn't registered as the system proxy and its root certificate isn't added to the trust store
- Routes the app with `devproxy run -- <command>`, which sets the proxy and certificate variables only for the command. The app keeps its original API URL

### Verification check

`.devproxy/agent-check/devproxyrc.json` mocks `https://api.contoso.com/dev-proxy-check` and blocks other requests to `api.contoso.com`. `verify.sh` calls it through Dev Proxy:

```bash
devproxy run -c .devproxy/agent-check/devproxyrc.json -- curl -sS https://api.contoso.com/dev-proxy-check | grep -q '"devProxy": "mocked"' && echo "Dev Proxy is ready"
```

It prints `Dev Proxy is ready` only when the response came from the mock. `api.contoso.com` doesn't need to be reachable. Dev Proxy starts on free ports, stops when `curl` exits and leaves nothing running.

Match the `$schema` version to the installed Dev Proxy version. Dev Proxy validates the config with the schemas it ships with, so validation works without network access.

### GitHub Copilot cloud agent

Copy `.github/workflows/copilot-setup-steps.yml` to the same path on your repository's default branch. The job must be named `copilot-setup-steps`.

- **Network:** setup steps run before the agent's firewall is enabled, so installation needs no allowlist changes. `registry.npmjs.org` is also in the firewall's recommended allowlist
- **Test the setup:** run the workflow from the repository's **Actions** tab, or change the file in a pull request

### OpenAI Codex cloud environments

In the environment's settings, add the contents of `codex/setup.sh` to the setup script.

- **Network:** the setup script has internet access. When you limit the agent's internet access, the "Common dependencies" preset includes `registry.npmjs.org`. The agent itself doesn't need access to install hosts after setup
- **Caching:** Codex caches the container after setup, so Dev Proxy stays installed until the cache is invalidated, for example when you change the setup script

### Claude Code cloud environments

In the environment's settings, add the contents of `claude-code/setup.sh` to the setup script. It runs as root on Ubuntu 24.04, which has Node.js preinstalled.

- **Network:** the default access level (Limited, with package managers allowed) includes `registry.npmjs.org`
- **Caching:** the environment is snapshotted after the setup script, so Dev Proxy stays installed in new sessions

### Dev containers and GitHub Codespaces

Copy `.devcontainer/devcontainer.json` to your repository, or add the Dev Proxy Feature to your existing `devcontainer.json` with `version` set to `beta` and `trustCertificate` set to `false`.

By default, the Feature trusts a Dev Proxy root certificate system-wide after the container is created. An agent doesn't need that, because `devproxy run` trusts the certificate only for the command it runs. Disable it in `devcontainer.json`, because runtime flags can't undo a trust change made when the container was created.

- **Network:** building the container needs `ghcr.io`, `github.com` and `release-assets.githubusercontent.com` (or `objects.githubusercontent.com`) to install the Feature and download Dev Proxy

### Install from a release instead of npm

If Node.js isn't available, download a release. Run the setup script from the home folder, because it creates a `devproxy-beta` folder in the current folder. The beta command is `devproxy-beta`, so link it as `devproxy`, which `verify.sh` calls:

```bash
cd ~ && bash -c "$(curl -sL https://aka.ms/devproxy/setup-beta.sh)"
ln -s "$HOME/devproxy-beta/devproxy-beta" "$HOME/devproxy-beta/devproxy"
export PATH="$PATH:$HOME/devproxy-beta"
```

After Dev Proxy v4.2.0 is released, use the stable installer instead:

```bash
cd ~ && bash -c "$(curl -sL https://aka.ms/devproxy/setup.sh)"
export PATH="$PATH:$HOME/devproxy"
```

The setup script adds its folder (`~/devproxy-beta` or `~/devproxy`) to `PATH` in your shell profile. Installation needs `aka.ms`, `raw.githubusercontent.com`, `api.github.com`, `github.com` and `release-assets.githubusercontent.com`.

### Dev Proxy versions before v4.2.0

`devproxy run` is available from Dev Proxy v4.2.0. With v4.1, run `./verify-v4.1.sh` instead of `./verify.sh`. It starts Dev Proxy in the background on a free port, exports its certificate without trusting it, sets the variables for `curl` and stops only the instance it started. If Dev Proxy doesn't start, the script exits before it sets the trap that stops it.

For Node.js apps, set `NODE_EXTRA_CA_CERTS` to the exported certificate and `NODE_USE_ENV_PROXY=1` (Node.js 24 or later) instead of `CURL_CA_BUNDLE`.

### Limitations

- **Unmocked requests:** Dev Proxy connects to upstream hosts directly and doesn't use the sandbox's `HTTPS_PROXY`. In sandboxes that send all outbound traffic through their own proxy, requests that Dev Proxy doesn't mock fail under `devproxy run`. Mock every API the command calls, or run commands that need the network outside `devproxy run`, so they keep the sandbox's proxy settings. Adding a host to `NO_PROXY` before `devproxy run` only helps when the sandbox allows direct connections to it, because the command then bypasses both Dev Proxy and the sandbox's proxy. Support for chaining to an upstream proxy is tracked in [dotnet/dev-proxy#2268](https://github.com/dotnet/dev-proxy/issues/2268)
- **Clients that ignore proxy variables:** some clients don't read `HTTPS_PROXY` or the certificate variables that `devproxy run` sets and need their own configuration

## Help

We do not support samples, but this community is always willing to help, and we want to improve these samples. We use GitHub to track issues, which makes it easy for community members to volunteer their time and help resolve issues.

You can try looking at [issues related to this sample](https://github.com/pnp/proxy-samples/issues?q=label%3A%22sample%3A%20coding-agent-environments%22) to see if anybody else is having the same issues.

If you encounter any issues using this sample, [create a new issue](https://github.com/pnp/proxy-samples/issues/new).

Finally, if you have an idea for improvement, [make a suggestion](https://github.com/pnp/proxy-samples/issues/new).

## Disclaimer

**THIS CODE IS PROVIDED *AS IS* WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING ANY IMPLIED WARRANTIES OF FITNESS FOR A PARTICULAR PURPOSE, MERCHANTABILITY, OR NON-INFRINGEMENT.**

![](https://m365-visitor-stats.azurewebsites.net/SamplesGallery/pnp-devproxy-coding-agent-environments)
