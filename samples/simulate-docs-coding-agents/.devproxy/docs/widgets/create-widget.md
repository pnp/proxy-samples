# Create a widget

Creates a new widget in your workspace.

```http
POST https://api.contoso.com/widgets/v3/widgets
Contoso-Api-Key: <your-api-key>
Content-Type: application/json
Idempotency-Key: <unique-request-id>

{
  "displayName": "Sprocket",
  "color": "blue"
}
```

## Request headers

Header|Required|Description
------|--------|-----------
`Contoso-Api-Key`|Yes|Your API key. See [Authentication](https://docs.contoso.com/widgets/authentication.md).
`Idempotency-Key`|Yes|A unique ID, for example a UUID, that you generate for each new widget. If you retry a request with the same key, the API returns the widget it already created instead of creating a duplicate. Requests without this header fail with `400 Bad Request`.

## Request body

Property|Type|Required|Description
--------|----|--------|-----------
`displayName`|string|Yes|Name of the widget. 1 to 64 characters.
`color`|string|No|One of `red`, `green`, `blue`. Default `green`.

## Response

`201 Created` with the new widget:

```json
{
  "widgetId": "wdg_01HZX3K9",
  "displayName": "Sprocket",
  "color": "blue",
  "createdAt": "2026-11-02T09:14:00Z"
}
```
