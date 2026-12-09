# Simulate rate limiting and errors on Postmark APIs

## Summary

This sample contains a preset to simulate rate limiting and random errors on Postmark APIs. Postmark APIs support rate limiting, which is a mechanism that informs developers of the available server resources and allows them to increase the data throughput by staying under the rate limits and avoiding throttling.

![Dev Proxy simulating errors on Postmark APIs](assets/postmark-errors.png)
![Dev Proxy simulating rate limiting on Postmark APIs](assets/postmark-rate-limiting.png)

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
1.3|January 25, 2024|Updated schema version
1.2|January 17, 2024|Updated plugin path
1.1|January 11, 2024|Updated to new format
1.0|January 7, 2024|Initial release

## Minimal path to awesome

- Get the sample:
  - Download just this sample:

      ```bash
      npx gitload-cli https://github.com/pnp/proxy-samples/tree/main/samples/postmark-rate-limiting-errors
      ```

    or

  - [Download as a .ZIP file](https://pnp.github.io/download-partial/?url=https://github.com/pnp/proxy-samples/tree/main/samples/postmark-rate-limiting-errors) and unzip it, or
  - Clone this repository
- Start Dev Proxy specifying the path to one of the config files, eg. `devproxy --config-file .devproxy/postmark-rate-limiting-rc.json`

## Features

- simulate rate limiting on Postmark APIs using the `postmark-rate-limiting-rc.json` preset
- simulate several Postmark API errors using the `postmark-errors-rc.json` preset

For more information about the configuration options, see the [documentation of the RateLimitingPlugin](https://learn.microsoft.com/microsoft-cloud/dev/dev-proxy/technical-reference/ratelimitingplugin).

## Help

We do not support samples, but this community is always willing to help, and we want to improve these samples. We use GitHub to track issues, which makes it easy for  community members to volunteer their time and help resolve issues.

You can try looking at [issues related to this sample](https://github.com/pnp/proxy-samples/issues?q=label%3A%22sample%3A%postmark-rate-limiting-errors%22) to see if anybody else is having the same issues.

If you encounter any issues using this sample, [create a new issue](https://github.com/pnp/proxy-samples/issues/new).

Finally, if you have an idea for improvement, [make a suggestion](https://github.com/pnp/proxy-samples/issues/new).

## Disclaimer

**THIS CODE IS PROVIDED *AS IS* WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING ANY IMPLIED WARRANTIES OF FITNESS FOR A PARTICULAR PURPOSE, MERCHANTABILITY, OR NON-INFRINGEMENT.**

![](https://m365-visitor-stats.azurewebsites.net/SamplesGallery/pnp-devproxy-postmark-rate-limiting-errors)
