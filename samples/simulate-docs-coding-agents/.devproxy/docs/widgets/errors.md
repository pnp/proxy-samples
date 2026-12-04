# Errors

When a request fails, the API returns an HTTP error status code and a JSON body with details:

```json
{
  "error": {
    "code": "WidgetNotFound",
    "message": "Widget wdg_01HZX3K9 doesn't exist.",
    "requestId": "req_7f3a9c"
  }
}
```

Include the `requestId` value when you contact Contoso support.

## Error codes

Status|Code|Description
------|----|-----------
400|`InvalidRequest`|The request is invalid, for example a required header or property is missing.
401|`InvalidApiKey`|The API key is missing or invalid.
404|`WidgetNotFound`|The widget doesn't exist.
429|`TooManyRequests`|You exceeded the rate limit of 60 requests per minute.
503|`ServiceUnavailable`|The service is temporarily unavailable.

## Handle throttling

When you exceed the rate limit, the API returns `429 Too Many Requests` with the `Contoso-Retry-After-Ms` response header. The header contains the number of **milliseconds** to wait before retrying. The API doesn't send the standard `Retry-After` header.

```javascript
if (res.status === 429) {
  const waitMs = Number(res.headers.get('Contoso-Retry-After-Ms'));
  await new Promise(resolve => setTimeout(resolve, waitMs));
  // retry the request
}
```

Retry `503` responses up to 3 times with exponential backoff, starting at 1 second.
