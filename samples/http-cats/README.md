# Simulate errors on Microsoft Graph with HTTP Cats

## Summary

**Testing doesn't have to boring!**

Use this preset to return funny cat images when simulating erroneous HTTP status codes for Microsoft Graph. When you test your app in the browser, and the Dev Proxy simulates an error, you will see a funny cat image instead of a boring error message. Have fun! 🐱

[HTTP cat](https://http.cat) pictures by Tomomi Imura.

![Dev Proxy simulating the 429 Too Many Request error on Microsoft Graph with an image of a cat](assets/429.png)
![Dev Proxy simulating the 500 Internal Server Error error on Microsoft Graph with an image of a cat](assets/500.png)
![Dev Proxy simulating the 503 Service Unavailable error on Microsoft Graph with an image of a cat](assets/503.png)

## Compatibility

![Dev Proxy v4.1.0](https://aka.ms/devproxy/badge/v4.1.0)

## Contributors

- [Waldek Mastykarz](https://github.com/waldekmastykarz)
- [Tomomi Imura](https://github.com/girliemac)

## Version history

Version|Date|Comments
-------|----|--------
1.26|December 9, 2026|Updated to Dev Proxy v4.1.0
1.25|October 29, 2026|Updated to Dev Proxy v4.0.0
1.24|September 28, 2026|Updated to Dev Proxy v3.3.1
1.23|July 1, 2026|Updated to Dev Proxy v3.1.0
1.22|June 17, 2026|Updated to Dev Proxy v3.0.1
1.12|May 30, 2026|Updated to Dev Proxy v3.0.0
1.11|March 26, 2026|Updated to Dev Proxy v2.3.0
1.10|March 11, 2026|Updated to Dev Proxy v2.2.0
1.9|February 4, 2026|Updated to Dev Proxy v2.1.0
1.8|January 18, 2026|Moved config files to .devproxy folder
1.7|January 5, 2026|Updated to Dev Proxy v2.0.0
1.6|June 27, 2025|Updated to 0.29 schema
1.5|February 11, 2025|Updated to 0.24 schema
1.4|January 17, 2024|Updated plugin path
1.3|January 11, 2024|Updated to new format
1.2|December 22, 2023|Updated to new format
1.1|November 14, 2023|Renamed to Dev Proxy
1.0|August 10, 2023|Initial release

## Minimal path to awesome

- Get the sample:
  - Download just this sample:

      ```bash
      npx gitload-cli https://github.com/pnp/proxy-samples/tree/main/samples/http-cats
      ```

    or

  - [Download as a .ZIP file](https://pnp.github.io/download-partial/?url=https://github.com/pnp/proxy-samples/tree/main/samples/http-cats) and unzip it, or
  - Clone this repository
- Start Dev Proxy by running `devproxy`

## Features

This preset contains images for the following HTTP status codes: 429, 500, 502, 503, 504 and 507.

Proxy will simulate these errors at random and return a funny cat imagine instead of a boring error message.

## Help

We do not support samples, but this community is always willing to help, and we want to improve these samples. We use GitHub to track issues, which makes it easy for  community members to volunteer their time and help resolve issues.

You can try looking at [issues related to this sample](https://github.com/pnp/proxy-samples/issues?q=label%3A%22sample%3A%20http-cats%22) to see if anybody else is having the same issues.

If you encounter any issues using this sample, [create a new issue](https://github.com/pnp/proxy-samples/issues/new).

Finally, if you have an idea for improvement, [make a suggestion](https://github.com/pnp/proxy-samples/issues/new).

## Disclaimer

**THIS CODE IS PROVIDED *AS IS* WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING ANY IMPLIED WARRANTIES OF FITNESS FOR A PARTICULAR PURPOSE, MERCHANTABILITY, OR NON-INFRINGEMENT.**

![](https://m365-visitor-stats.azurewebsites.net/SamplesGallery/pnp-devproxy-http-cats)
