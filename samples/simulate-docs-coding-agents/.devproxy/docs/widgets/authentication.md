# Authentication

Every request to the Contoso Widgets API must include an API key. Requests without a valid key fail with `401 Unauthorized`.

## Base URL

```text
https://api.contoso.com/widgets/v3
```

## Send the API key

Pass the API key in the `Contoso-Api-Key` request header. Don't use the `Authorization` header: the API ignores it.

```http
GET https://api.contoso.com/widgets/v3/widgets
Contoso-Api-Key: <your-api-key>
```

## Store the API key

Don't hard-code the API key in your code. Read it from the `CONTOSO_API_KEY` environment variable.

```javascript
const apiKey = process.env.CONTOSO_API_KEY;
if (!apiKey) {
  throw new Error('Set the CONTOSO_API_KEY environment variable');
}
```

## Workspace

Each API key belongs to a single workspace. You don't need to pass the workspace ID in your requests: the API resolves it from the API key.
