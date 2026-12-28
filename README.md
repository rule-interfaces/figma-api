# figma-api

An unofficial interface for the Figma API. Not affiliated with or endorsed by Figma.

An unofficial Swift interface for the Figma REST API.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/figma-api", branch: "main")`
- `.product(name: "Figma", package: "figma-api")`
- `.product(name: "Figma HTTP Client", package: "figma-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Figma Test Support", package: "figma-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Figma` (library)
- `Figma HTTP Client` (library)
- `Figma Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `FigmaContracts.API.V1.ActivityLogs`

- `list(_:)`: `GET /v1/activity_logs`

### `FigmaContracts.API.V1.AiUsage.Daily`

- `list(_:)`: `GET /v1/ai_usage/daily`

### `FigmaContracts.API.V1.Analytics.Libraries.Component.Actions`

- `list(fileKey:_:)`: `GET /v1/analytics/libraries/{fileKey}/component/actions`

### `FigmaContracts.API.V1.Analytics.Libraries.Component.Usages`

- `list(fileKey:_:)`: `GET /v1/analytics/libraries/{fileKey}/component/usages`

### `FigmaContracts.API.V1.Analytics.Libraries.Style.Actions`

- `list(fileKey:_:)`: `GET /v1/analytics/libraries/{fileKey}/style/actions`

### `FigmaContracts.API.V1.Analytics.Libraries.Style.Usages`

- `list(fileKey:_:)`: `GET /v1/analytics/libraries/{fileKey}/style/usages`

### `FigmaContracts.API.V1.Analytics.Libraries.Variable.Actions`

- `list(fileKey:_:)`: `GET /v1/analytics/libraries/{fileKey}/variable/actions`

### `FigmaContracts.API.V1.Analytics.Libraries.Variable.Usages`

- `list(fileKey:_:)`: `GET /v1/analytics/libraries/{fileKey}/variable/usages`

### `FigmaContracts.API.V1.ComponentSets`

- `get(key:)`: `GET /v1/component_sets/{key}`

### `FigmaContracts.API.V1.Components`

- `get(key:)`: `GET /v1/components/{key}`

### `FigmaContracts.API.V1.DevResources`

- `create(_:)`: `POST /v1/dev_resources`
- `update(_:)`: `PUT /v1/dev_resources`

### `FigmaContracts.API.V1.DeveloperLogs`

- `create(_:)`: `POST /v1/developer_logs`

### `FigmaContracts.API.V1.Files`

- `get(fileKey:_:)`: `GET /v1/files/{fileKey}`
- `duplicate(fileKey:_:)`: `POST /v1/files/{fileKey}/duplicate`

### `FigmaContracts.API.V1.Files.Comments`

- `list(fileKey:_:)`: `GET /v1/files/{fileKey}/comments`
- `create(fileKey:_:)`: `POST /v1/files/{fileKey}/comments`
- `delete(fileKey:commentId:)`: `DELETE /v1/files/{fileKey}/comments/{commentId}`

### `FigmaContracts.API.V1.Files.Comments.Reactions`

- `list(fileKey:commentId:_:)`: `GET /v1/files/{fileKey}/comments/{commentId}/reactions`
- `create(fileKey:commentId:_:)`: `POST /v1/files/{fileKey}/comments/{commentId}/reactions`
- `delete(fileKey:commentId:_:)`: `DELETE /v1/files/{fileKey}/comments/{commentId}/reactions`

### `FigmaContracts.API.V1.Files.ComponentSets`

- `list(fileKey:)`: `GET /v1/files/{fileKey}/component_sets`

### `FigmaContracts.API.V1.Files.Components`

- `list(fileKey:)`: `GET /v1/files/{fileKey}/components`

### `FigmaContracts.API.V1.Files.DevResources`

- `list(fileKey:_:)`: `GET /v1/files/{fileKey}/dev_resources`
- `delete(fileKey:devResourceId:)`: `DELETE /v1/files/{fileKey}/dev_resources/{devResourceId}`

### `FigmaContracts.API.V1.Files.Images`

- `get(fileKey:)`: `GET /v1/files/{fileKey}/images`

### `FigmaContracts.API.V1.Files.Meta`

- `get(fileKey:)`: `GET /v1/files/{fileKey}/meta`

### `FigmaContracts.API.V1.Files.Nodes`

- `get(fileKey:_:)`: `GET /v1/files/{fileKey}/nodes`

### `FigmaContracts.API.V1.Files.Styles`

- `list(fileKey:)`: `GET /v1/files/{fileKey}/styles`

### `FigmaContracts.API.V1.Files.Variables`

- `update(fileKey:_:)`: `POST /v1/files/{fileKey}/variables`

### `FigmaContracts.API.V1.Files.Variables.Local`

- `get(fileKey:)`: `GET /v1/files/{fileKey}/variables/local`

### `FigmaContracts.API.V1.Files.Variables.Published`

- `get(fileKey:)`: `GET /v1/files/{fileKey}/variables/published`

### `FigmaContracts.API.V1.Files.Versions`

- `list(fileKey:_:)`: `GET /v1/files/{fileKey}/versions`

### `FigmaContracts.API.V1.Images`

- `get(fileKey:_:)`: `GET /v1/images/{fileKey}`

### `FigmaContracts.API.V1.Me`

- `get()`: `GET /v1/me`

### `FigmaContracts.API.V1.Oembed`

- `get(_:)`: `GET /v1/oembed`

### `FigmaContracts.API.V1.Payments`

- `get(_:)`: `GET /v1/payments`

### `FigmaContracts.API.V1.Projects.Files`

- `list(projectId:_:)`: `GET /v1/projects/{projectId}/files`

### `FigmaContracts.API.V1.Projects.Meta`

- `get(projectId:)`: `GET /v1/projects/{projectId}/meta`

### `FigmaContracts.API.V1.Styles`

- `get(key:)`: `GET /v1/styles/{key}`

### `FigmaContracts.API.V1.Teams`

- `create(_:)`: `POST /v1/teams`
- `get(teamId:)`: `GET /v1/teams/{teamId}`
- `invite(teamId:_:)`: `POST /v1/teams/{teamId}/invites`
- `createFolder(teamId:_:)`: `POST /v1/teams/{teamId}/folders`

### `FigmaContracts.API.V1.Teams.ComponentSets`

- `list(teamId:_:)`: `GET /v1/teams/{teamId}/component_sets`

### `FigmaContracts.API.V1.Teams.Components`

- `list(teamId:_:)`: `GET /v1/teams/{teamId}/components`

### `FigmaContracts.API.V1.Teams.Projects`

- `list(teamId:)`: `GET /v1/teams/{teamId}/projects`

### `FigmaContracts.API.V1.Teams.Styles`

- `list(teamId:_:)`: `GET /v1/teams/{teamId}/styles`

### `FigmaContracts.API.V2.Folders.Files`

- `list(folderId:_:)`: `GET /v2/folders/{folderId}/files`

### `FigmaContracts.API.V2.Folders.Folders`

- `list(folderId:)`: `GET /v2/folders/{folderId}/folders`

### `FigmaContracts.API.V2.Folders.Meta`

- `get(folderId:)`: `GET /v2/folders/{folderId}/meta`

### `FigmaContracts.API.V2.Teams.Folders`

- `list(teamId:)`: `GET /v2/teams/{teamId}/folders`

### `FigmaContracts.API.V2.Teams.Webhooks`

- `list(teamId:)`: `GET /v2/teams/{teamId}/webhooks`

### `FigmaContracts.API.V2.Webhooks`

- `list(_:)`: `GET /v2/webhooks`
- `create(_:)`: `POST /v2/webhooks`
- `get(webhookId:)`: `GET /v2/webhooks/{webhookId}`
- `update(webhookId:_:)`: `PUT /v2/webhooks/{webhookId}`
- `delete(webhookId:)`: `DELETE /v2/webhooks/{webhookId}`

### `FigmaContracts.API.V2.Webhooks.Requests`

- `list(webhookId:)`: `GET /v2/webhooks/{webhookId}/requests`

## Laws

- `Figma.API.Laws.reads(_:)`

## Left out

- What Figma serves and its description does not state: the OAuth 2 token and refresh calls (`/v1/oauth/token`, `/v1/oauth/refresh`), and the bodies that webhooks send to your server.
- Getting and renewing an access token: `Figma.client(accessToken:over:)` sends the token it is given.

## Notice

`Tests/Fixtures/openapi.yaml` is Figma's own description, 59 operations, copied unchanged from [figma/rest-api-spec](https://github.com/figma/rest-api-spec/blob/af027cd20aca8326a41115e4d15bbdf875158e81/openapi/openapi.yaml). It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Figma, which neither makes nor endorses it.

`swift run --traits Generator "Figma Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.
