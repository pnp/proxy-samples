# Microsoft Graph mocks from Microsoft Graph API docs with sandbox data

## Summary

This sample contains mocks for the Microsoft Graph API based on the Microsoft Graph API documentation. Mocks are created based on sample requests and responses included in the Microsoft Graph documentation. Mocks are extended with the data from sandbox, which is used by Microsoft Graph Explorer and other Microsoft's properties.

Using these mocks, you can simulate calling Microsoft Graph API without having to connect to the actual service. This is useful for testing and development purposes. These mocks are also helpful when you want to demo time-sensitive functionality such as recently opened files, without having to generate activity on your tenant for Microsoft Graph to return the data.

![Dev Proxy simulating mocking Microsoft Graph API request to /users](assets/screenshot.png)

## Compatibility

![Dev Proxy v4.1.0](https://aka.ms/devproxy/badge/v4.1.0)

## Contributors

- [Waldek Mastykarz](https://github.com/waldekmastykarz)

## Version history

Version|Date|Comments
-------|----|--------
1.27|December 9, 2026|Updated to Dev Proxy v4.1.0
1.26|October 29, 2026|Updated to Dev Proxy v4.0.0
1.25|September 28, 2026|Updated to Dev Proxy v3.3.1
1.24|July 1, 2026|Updated to Dev Proxy v3.1.0
1.23|June 17, 2026|Updated to Dev Proxy v3.0.1
1.13|May 30, 2026|Updated to Dev Proxy v3.0.0
1.12|March 26, 2026|Updated to Dev Proxy v2.3.0
1.11|March 11, 2026|Updated to Dev Proxy v2.2.0
1.10|February 4, 2026|Updated to Dev Proxy v2.1.0
1.9|January 18, 2026|Moved config files to .devproxy folder
1.8|January 5, 2026|Updated to Dev Proxy v2.0.0
1.7|June 27, 2025|Updated to Dev Proxy v0.29.2
1.6.1|April 9, 2025|Fixed bugs
1.6|February 19, 2025|Updated mocks, added preset
1.5|January 25, 2024|Updated schema version
1.4|January 11, 2024|Updated to new format
1.3|December 22, 2023|Updated to new format
1.2|November 17, 2023|Updated mocks
1.1|November 14, 2023|Renamed to Dev Proxy
1.0|September 22, 2023|Initial release

## Minimal path to awesome

- Get the sample:
  - Download just this sample:

      ```bash
      npx gitload-cli https://github.com/pnp/proxy-samples/tree/main/samples/microsoft-graph-sandbox-mocks
      ```

    or

  - [Download as a .ZIP file](https://pnp.github.io/download-partial/?url=https://github.com/pnp/proxy-samples/tree/main/samples/microsoft-graph-sandbox-mocks) and unzip it, or
  - Clone this repository
- Start Dev Proxy specifying the path to one of the mock files, eg. `devproxy --mocks-file graph-proxy-mocks-sandbox.json`

## Features

The sample contains three mock files:

- mocks for Microsoft Graph v1.0 endpoints (`graph-v1_0-proxy-mocks-sandbox.json`)
- mocks for Microsoft Graph beta endpoints (`graph-beta-proxy-mocks-sandbox.json`)
- mocks combining both v1.0 and beta endpoints (`graph-proxy-mocks-sandbox.json`)

If you only use v1.0 or beta Microsoft Graph endpoints, you can load the specific mocks file for better performance. If you want to mock requests to both v1.0 and beta endpoints, you can use the combined file instead.

## Help

We do not support samples, but this community is always willing to help, and we want to improve these samples. We use GitHub to track issues, which makes it easy for  community members to volunteer their time and help resolve issues.

You can try looking at [issues related to this sample](https://github.com/pnp/proxy-samples/issues?q=label%3A%22sample%3A%20microsoft-graph-sandbox-mocks%22) to see if anybody else is having the same issues.

If you encounter any issues using this sample, [create a new issue](https://github.com/pnp/proxy-samples/issues/new).

Finally, if you have an idea for improvement, [make a suggestion](https://github.com/pnp/proxy-samples/issues/new).

## Disclaimer

**THIS CODE IS PROVIDED *AS IS* WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING ANY IMPLIED WARRANTIES OF FITNESS FOR A PARTICULAR PURPOSE, MERCHANTABILITY, OR NON-INFRINGEMENT.**

![](https://m365-visitor-stats.azurewebsites.net/SamplesGallery/pnp-devproxy-microsoft-graph-sandbox-mocks)
