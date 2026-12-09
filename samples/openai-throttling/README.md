# Simulate throttling of the OpenAI API

## Summary

This sample contains a preset and mocks to simulate the throttling of the OpenAI API.

As more and more applications use OpenAI API to use AI, it's important that developers can verify that their apps can properly handle cases when the API is throttled. Especially when the app is using lower-tier API plans, throttling is more likely to happen so validating the app's behavior is crucial to ensure great user experience.

Using this preset you can simulate throttling of the OpenAI API and see how your app will handle it.

![Dev Proxy simulating throttling of the OpenAI API when exceeded the number of tokens per minute](assets/throttling-tokens.png)

## Compatibility

![Dev Proxy v4.1.0](https://aka.ms/devproxy/badge/v4.1.0)

## Contributors

- [Waldek Mastykarz](https://github.com/waldekmastykarz)

## Version history

Version|Date|Comments
-------|----|--------
1.29|December 9, 2026|Updated to Dev Proxy v4.1.0
1.28|October 29, 2026|Updated to Dev Proxy v4.0.0
1.27|October 3, 2026|Added `devproxy config get` steps
1.26|September 28, 2026|Updated to Dev Proxy v3.3.1
1.25|September 28, 2026|Updated error responses to match the current OpenAI API: overload is a 503, added `slow_down` and `credit_balance_exhausted`
1.24|July 1, 2026|Updated to Dev Proxy v3.1.0
1.23|June 17, 2026|Updated to Dev Proxy v3.0.1
1.13|May 30, 2026|Updated to Dev Proxy v3.0.0
1.12|March 26, 2026|Updated to Dev Proxy v2.3.0
1.11|March 11, 2026|Updated to Dev Proxy v2.2.0
1.10|February 4, 2026|Updated to Dev Proxy v2.1.0
1.9|January 18, 2026|Moved config files to .devproxy folder
1.8|January 5, 2026|Updated to Dev Proxy v2.0.0
1.7|June 27, 2025|Updated to Dev Proxy v0.29.2
1.6|January 9, 2025|Updated to Dev Proxy v0.23
1.5|January 17, 2024|Updated plugin path
1.4|January 11, 2024|Updated to new format
1.3|January 7, 2024|Added new throttling error
1.2|December 22, 2023|Updated to new format
1.1|November 14, 2023|Renamed to Dev Proxy
1.0|August 10, 2023|Initial release

## Minimal path to awesome

- Get the sample:
  - Download just this sample:

      ```bash
      npx gitload-cli https://github.com/pnp/proxy-samples/tree/main/samples/openai-throttling
      ```

    or

  - [Download as a .ZIP file](https://pnp.github.io/download-partial/?url=https://github.com/pnp/proxy-samples/tree/main/samples/openai-throttling) and unzip it, or
  - Clone this repository
- Start Dev Proxy by running `devproxy` in the sample's folder

Alternatively, download the preset with Dev Proxy and start it from any folder:

```bash
devproxy config get openai-throttling
devproxy --config-file "~dataFolder/configs/openai-throttling/.devproxy/devproxyrc.json"
```

## Features

This preset simulates the throttling and capacity errors that the OpenAI API currently documents:

- `429` exceeded tokens per minute (`rate_limit_exceeded`), with a `Retry-After` header
  ![Dev Proxy simulating throttling of the OpenAI API when exceeded the number of tokens per minute](assets/throttling-tokens.png)
- `429` exceeded requests per minute (`rate_limit_exceeded`), with a `Retry-After` header
  ![Dev Proxy simulating throttling of the OpenAI API when exceeded the number of requests per minute](assets/throttling-requests.png)
- `429` request rate increased too quickly (`slow_down`), with a `Retry-After` header
- `429` no prepaid credits remaining (`credit_balance_exhausted`). Retrying doesn't help, so your app shouldn't retry it.
- `503` model temporarily overloaded (`server_is_overloaded`), with a `Retry-After` header
  ![Dev Proxy simulating throttling of the OpenAI API when the server is overloaded](assets/throttling-overloaded.png)

Proxy will simulate one of these errors at random. The `RetryAfterPlugin` checks that your app waits for the time specified in the `Retry-After` header before retrying.

The error responses are modeled after the [OpenAI API error codes](https://developers.openai.com/api/docs/guides/error-codes).

## Help

We do not support samples, but this community is always willing to help, and we want to improve these samples. We use GitHub to track issues, which makes it easy for  community members to volunteer their time and help resolve issues.

You can try looking at [issues related to this sample](https://github.com/pnp/proxy-samples/issues?q=label%3A%22sample%3A%20openai-throttling%22) to see if anybody else is having the same issues.

If you encounter any issues using this sample, [create a new issue](https://github.com/pnp/proxy-samples/issues/new).

Finally, if you have an idea for improvement, [make a suggestion](https://github.com/pnp/proxy-samples/issues/new).

## Disclaimer

**THIS CODE IS PROVIDED *AS IS* WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING ANY IMPLIED WARRANTIES OF FITNESS FOR A PARTICULAR PURPOSE, MERCHANTABILITY, OR NON-INFRINGEMENT.**

![](https://m365-visitor-stats.azurewebsites.net/SamplesGallery/pnp-devproxy-openai-throttling)
