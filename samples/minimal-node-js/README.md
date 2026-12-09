# Minimal Node.js app using Dev Proxy

## Summary

This sample demonstrates the minimal setup to use Dev Proxy with a Node.js application. It shows how to:

- Configure Dev Proxy to intercept API requests
- Use Node.js 24's built-in HTTP proxy support via `NODE_USE_ENV_PROXY`
- Mock API responses using the MockResponsePlugin
- Use top-level await (ES modules)

The sample makes a single API call to JSONPlaceholder and returns a mocked response, demonstrating how Dev Proxy intercepts and replaces the real API call using Node.js 24's native proxy support.

![Dev Proxy mocking a Node.js API request](assets/screenshot.png)

## Compatibility

![Dev Proxy v4.1.0](https://aka.ms/devproxy/badge/v4.1.0)

## Contributors

- [Waldek Mastykarz](https://github.com/waldekmastykarz)

## Version history

Version|Date|Comments
-------|----|--------
1.11|December 9, 2026|Updated to Dev Proxy v4.1.0
1.10|October 29, 2026|Updated to Dev Proxy v4.0.0
1.9|September 28, 2026|Updated to Dev Proxy v3.3.1
1.8|July 1, 2026|Updated to Dev Proxy v3.1.0
1.7|June 17, 2026|Updated to Dev Proxy v3.0.1
1.6|May 30, 2026|Updated to Dev Proxy v3.0.0
1.5|March 26, 2026|Updated to Dev Proxy v2.3.0
1.4|March 11, 2026|Updated to Dev Proxy v2.2.0
1.3|February 4, 2026|Updated to Dev Proxy v2.1.0
1.2|January 18, 2026|Fixed sample metadata
1.1|January 6, 2026|Updated to use Node.js 24 built-in proxy support
1.0|January 5, 2026|Initial release

## Prerequisites

- [Dev Proxy](https://aka.ms/devproxy)
- [Node.js 24+](https://nodejs.org) (required for built-in proxy support)

## Minimal path to awesome

- Get the sample:
  - Download just this sample:

      ```bash
      npx gitload-cli https://github.com/pnp/proxy-samples/tree/main/samples/minimal-node-js
      ```

    or

  - [Download as a .ZIP file](https://pnp.github.io/download-partial/?url=https://github.com/pnp/proxy-samples/tree/main/samples/minimal-node-js) and unzip it, or
  - Clone this repository
- Navigate to the sample folder: `cd samples/minimal-node-js`
- Run `npm install` to install dependencies
- Run `npm start` to start Dev Proxy and the sample app
- Observe the mocked API response in the console with headers `x-powered-by: Dev Proxy` and `x-mocked-by: Dev Proxy MockResponsePlugin`

## Features

This sample illustrates the following concepts:

- Configuring Dev Proxy with a `.devproxy/devproxyrc.json` file
- Using Node.js 24's `NODE_USE_ENV_PROXY` for built-in HTTP proxy support
- Using top-level await with ES modules
- Using MockResponsePlugin to return custom API responses
- Adding custom headers to mocked responses

## How it works

Node.js 24 introduced built-in HTTP proxy support. When `NODE_USE_ENV_PROXY=1` is set, Node.js automatically routes `fetch()` requests through the proxy specified in `HTTP_PROXY` and `HTTPS_PROXY` environment variables. This eliminates the need for third-party proxy agents or manual proxy configuration.

```bash
NODE_USE_ENV_PROXY=1 HTTP_PROXY=http://127.0.0.1:8000 HTTPS_PROXY=http://127.0.0.1:8000 node app.js
```

## Help

We do not support samples, but this community is always willing to help, and we want to improve these samples. We use GitHub to track issues, which makes it easy for community members to volunteer their time and help resolve issues.

You can try looking at [issues related to this sample](https://github.com/pnp/proxy-samples/issues?q=label%3A%22sample%3A%20minimal-node-js%22) to see if anybody else is having the same issues.

If you encounter any issues using this sample, [create a new issue](https://github.com/pnp/proxy-samples/issues/new).

Finally, if you have an idea for improvement, [make a suggestion](https://github.com/pnp/proxy-samples/issues/new).

## Disclaimer

**THIS CODE IS PROVIDED *AS IS* WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING ANY IMPLIED WARRANTIES OF FITNESS FOR A PARTICULAR PURPOSE, MERCHANTABILITY, OR NON-INFRINGEMENT.**

![](https://m365-visitor-stats.azurewebsites.net/SamplesGallery/pnp-devproxy-minimal-node-js)
