# Minimal Python app using Dev Proxy

## Summary

This sample demonstrates the minimal setup to use Dev Proxy with a Python application. It shows how to configure the `requests` library to route traffic through Dev Proxy and receive mocked API responses.

![Dev Proxy simulating mocking JSONPlaceholder API request in Python](assets/screenshot.png)

## Compatibility

![Dev Proxy v4.1.0](https://aka.ms/devproxy/badge/v4.1.0)

## Contributors

- [Waldek Mastykarz](https://github.com/waldekmastykarz)

## Version history

Version|Date|Comments
-------|----|--------
1.10|December 9, 2026|Updated to Dev Proxy v4.1.0
1.9|October 29, 2026|Updated to Dev Proxy v4.0.0
1.8|September 28, 2026|Updated to Dev Proxy v3.3.1
1.7|July 1, 2026|Updated to Dev Proxy v3.1.0
1.6|June 17, 2026|Updated to Dev Proxy v3.0.1
1.5|May 30, 2026|Updated to Dev Proxy v3.0.0
1.4|March 26, 2026|Updated to Dev Proxy v2.3.0
1.3|March 11, 2026|Updated to Dev Proxy v2.2.0
1.2|February 4, 2026|Updated to Dev Proxy v2.1.0
1.1|January 18, 2026|Fixed sample metadata
1.0|January 5, 2026|Initial release

## Prerequisites

- [uv](https://docs.astral.sh/uv/)
- [Dev Proxy](https://aka.ms/devproxy)

## Minimal path to awesome

- Get the sample:
  - Download just this sample:

      ```bash
      npx gitload-cli https://github.com/pnp/proxy-samples/tree/main/samples/minimal-python
      ```

    or

  - [Download as a .ZIP file](https://pnp.github.io/download-partial/?url=https://github.com/pnp/proxy-samples/tree/main/samples/minimal-python) and unzip it, or
  - Clone this repository
- Navigate to the sample folder
- In one terminal, start Dev Proxy:

  ```bash
  devproxy
  ```

- In another terminal, run the app:

  ```bash
  uv run app.py
  ```

- Observe the mocked API response in the console

## Features

This sample demonstrates:

- Configuring Python's `requests` library to use Dev Proxy
- Disabling SSL verification for Dev Proxy's self-signed certificate
- Using MockResponsePlugin to return mocked API responses
- Adding custom headers to identify mocked responses

## Help

We do not support samples, but this community is always willing to help, and we want to improve these samples. We use GitHub to track issues, which makes it easy for community members to volunteer their time and help resolve issues.

You can try looking at [issues related to this sample](https://github.com/pnp/proxy-samples/issues?q=label%3A%22sample%3A%20minimal-python%22) to see if anybody else is having the same issues.

If you encounter any issues using this sample, [create a new issue](https://github.com/pnp/proxy-samples/issues/new).

Finally, if you have an idea for improvement, [make a suggestion](https://github.com/pnp/proxy-samples/issues/new).

## Disclaimer

**THIS CODE IS PROVIDED *AS IS* WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING ANY IMPLIED WARRANTIES OF FITNESS FOR A PARTICULAR PURPOSE, MERCHANTABILITY, OR NON-INFRINGEMENT.**

![](https://m365-visitor-stats.azurewebsites.net/SamplesGallery/pnp-devproxy-minimal-python)
