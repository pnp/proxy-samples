# Simulate creating a Microsoft Graph connector and its schema

## Summary

This sample contains a Dev Proxy mock file that simulates responses for creating a Microsoft Graph connector and provisioning its schema. Provisioning Graph connector schema is a long-running operation, and to simulate checking the status of the provisioning operation, the mock uses simulating the n-th request feature of the Developer Proxy.

![Dev Proxy simulating rate limiting on Microsoft Graph APIs](assets/devproxy-mock-nth-request-create-connector.png)

## Compatibility

![Dev Proxy v4.1.0](https://aka.ms/devproxy/badge/v4.1.0)

## Contributors

- [Waldek Mastykarz](https://github.com/waldekmastykarz)

## Version history

Version|Date|Comments
-------|----|--------
1.24|December 9, 2026|Updated to Dev Proxy v4.1.0
1.23|October 29, 2026|Updated to Dev Proxy v4.0.0
1.22|September 28, 2026|Updated to Dev Proxy v3.3.1
1.21|July 1, 2026|Updated to Dev Proxy v3.1.0
1.20|June 17, 2026|Updated to Dev Proxy v3.0.1
1.10|May 30, 2026|Updated to Dev Proxy v3.0.0
1.9|March 26, 2026|Updated to Dev Proxy v2.3.0
1.8|March 11, 2026|Updated to Dev Proxy v2.2.0
1.7|February 4, 2026|Updated to Dev Proxy v2.1.0
1.6|January 18, 2026|Moved config files to .devproxy folder
1.5|January 5, 2026|Updated to Dev Proxy v2.0.0
1.4|June 27, 2025|Updated to Dev Proxy v0.29.2
1.3|January 11, 2024|Updated to new format
1.2|December 22, 2023|Updated to new format
1.1|November 14, 2023|Renamed to Dev Proxy
1.0|October 5, 2023|Updated sample to use PATCH for creating the schema
1.0|September 8, 2023|Initial release

## Minimal path to awesome

- Get the sample:
  - Download just this sample:

      ```bash
      npx gitload-cli https://github.com/pnp/proxy-samples/tree/main/samples/microsoft-graph-connector
      ```

    or

  - [Download as a .ZIP file](https://pnp.github.io/download-partial/?url=https://github.com/pnp/proxy-samples/tree/main/samples/microsoft-graph-connector) and unzip it, or
  - Clone this repository
- Start Dev Proxy specifying the path to the mock file, eg. `devproxy --mocks-file microsoft-graph-connector.json`

## Features

This mock file simulates Microsoft Graph API responses for:

- creating a Microsoft Graph connector
- creating a Microsoft Graph connector schema
- checking the status of the schema provisioning operation
- completing the schema provisioning operation with a success

For more information about mocking requests see the [documentation](https://learn.microsoft.com/microsoft-cloud/dev/dev-proxy/how-to/mock-responses).

## Help

We do not support samples, but this community is always willing to help, and we want to improve these samples. We use GitHub to track issues, which makes it easy for  community members to volunteer their time and help resolve issues.

You can try looking at [issues related to this sample](https://github.com/pnp/proxy-samples/issues?q=label%3A%22sample%3A%20microsoft-graph-connector%22) to see if anybody else is having the same issues.

If you encounter any issues using this sample, [create a new issue](https://github.com/pnp/proxy-samples/issues/new).

Finally, if you have an idea for improvement, [make a suggestion](https://github.com/pnp/proxy-samples/issues/new).

## Disclaimer

**THIS CODE IS PROVIDED *AS IS* WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING ANY IMPLIED WARRANTIES OF FITNESS FOR A PARTICULAR PURPOSE, MERCHANTABILITY, OR NON-INFRINGEMENT.**

![](https://m365-visitor-stats.azurewebsites.net/SamplesGallery/pnp-devproxy-microsoft-graph-connector)
