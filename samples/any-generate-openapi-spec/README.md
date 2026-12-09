# Generate an OpenAPI spec for any API

## Summary

This sample contains a preset that allows you to generate an OpenAPI spec for any API. By specifying the URLs of the API for which you want to generate an OpenAPI spec, Dev Proxy will intercept all requests to that API and generate an OpenAPI spec based on the requests and responses.

![Dev Proxy generated an OpenAPI spec for a JSON placeholder API](assets/screenshot.png)

## Compatibility

![Dev Proxy v4.1.0](https://aka.ms/devproxy/badge/v4.1.0)

## Contributors

- [Waldek Mastykarz](https://github.com/waldekmastykarz)
- [Garry Trinder](https://github.com/garrytrinder)

## Version history

Version|Date|Comments
-------|----|--------
1.12|December 9, 2026|Updated to Dev Proxy v4.1.0
1.11|October 29, 2026|Updated to Dev Proxy v4.0.0
1.10|September 28, 2026|Updated to Dev Proxy v3.3.1
1.9|July 1, 2026|Updated to Dev Proxy v3.1.0
1.8|June 17, 2026|Updated to Dev Proxy v3.0.1
1.7|May 30, 2026|Updated to Dev Proxy v3.0.0
1.6|March 26, 2026|Updated to Dev Proxy v2.3.0
1.5|March 11, 2026|Updated to Dev Proxy v2.2.0
1.4|February 4, 2026|Updated to Dev Proxy v2.1.0
1.3|January 18, 2026|Moved config files to .devproxy folder
1.2|January 5, 2026|Updated to Dev Proxy v2.0.0
1.1|June 27, 2025|Updated to Dev Proxy v0.29.2
1.0|January 29, 2024|Initial release

## Minimal path to awesome

- Get the sample:
  - Download just this sample:

      ```bash
      npx gitload-cli https://github.com/pnp/proxy-samples/tree/main/samples/any-generate-openapi-spec
      ```

    or

  - [Download as a .ZIP file](https://pnp.github.io/download-partial/?url=https://github.com/pnp/proxy-samples/tree/main/samples/any-generate-openapi-spec) and unzip it, or
  - Clone this repository
- Start Dev Proxy specifying the URL of the API for which you want to generate an OpenAPI spec, eg. `devproxy --urls-to-watch "https://api.contoso.com/*" --record`
- Use your application to issue API requests
- Stop Dev Proxy
- Open the generated OpenAPI spec in the current working folder

## Features

This is a generic preset for generating OpenAPI specs for any API. The preset doesn't contain a URL and requires you to specify the URL using the `--urls-to-watch, -u` option.

For more information about the configuration options, see the [documentation of the OpenApiSpecGenerator](https://learn.microsoft.com/microsoft-cloud/dev/dev-proxy/technical-reference/openapispecgeneratorplugin).

## Help

We do not support samples, but this community is always willing to help, and we want to improve these samples. We use GitHub to track issues, which makes it easy for  community members to volunteer their time and help resolve issues.

You can try looking at [issues related to this sample](https://github.com/pnp/proxy-samples/issues?q=label%3A%22sample%3A%any-generate-openapi-spec%22) to see if anybody else is having the same issues.

If you encounter any issues using this sample, [create a new issue](https://github.com/pnp/proxy-samples/issues/new).

Finally, if you have an idea for improvement, [make a suggestion](https://github.com/pnp/proxy-samples/issues/new).

## Disclaimer

**THIS CODE IS PROVIDED *AS IS* WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING ANY IMPLIED WARRANTIES OF FITNESS FOR A PARTICULAR PURPOSE, MERCHANTABILITY, OR NON-INFRINGEMENT.**

![](https://m365-visitor-stats.azurewebsites.net/SamplesGallery/pnp-devproxy-any-generate-openapi-spec)
