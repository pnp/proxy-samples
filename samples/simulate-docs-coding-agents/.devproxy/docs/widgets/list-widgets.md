# List widgets

Returns the widgets in your workspace, sorted by creation date, newest first.

```http
GET https://api.contoso.com/widgets/v3/widgets
Contoso-Api-Key: <your-api-key>
```

## Query parameters

Parameter|Type|Description
---------|----|-----------
`pageSize`|integer|Number of widgets to return per page. Minimum `1`, maximum `25`, default `10`.
`pageToken`|string|Token of the page to retrieve. Use the value of `nextPageToken` from the previous response. Omit to get the first page.
`color`|string|Return only widgets with this color. One of `red`, `green`, `blue`.

## Response

```json
{
  "items": [
    {
      "widgetId": "wdg_01HZX3K9",
      "displayName": "Sprocket",
      "color": "blue",
      "createdAt": "2026-11-02T09:14:00Z"
    }
  ],
  "nextPageToken": "eyJvZmZzZXQiOjEwfQ"
}
```

## Paging

The API returns results in pages. To get all widgets, keep requesting pages, passing the `nextPageToken` value from the previous response as the `pageToken` query parameter. When there are no more pages, the response doesn't include the `nextPageToken` property.

Don't build page tokens yourself and don't use `offset` or `page` parameters: the API ignores them.

```javascript
const widgets = [];
let pageToken;

do {
  const url = new URL('https://api.contoso.com/widgets/v3/widgets');
  url.searchParams.set('pageSize', '25');
  if (pageToken) {
    url.searchParams.set('pageToken', pageToken);
  }

  const res = await fetch(url, {
    headers: { 'Contoso-Api-Key': process.env.CONTOSO_API_KEY }
  });
  const page = await res.json();
  widgets.push(...page.items);
  pageToken = page.nextPageToken;
} while (pageToken);
```
