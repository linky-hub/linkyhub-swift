# Linky Hub Swift SDK

Official Swift client for the [Linky Hub API](https://linkyhub.net/api/v3) (v3). Swift 6, async/await,
iOS 13+, macOS 10.15+, tvOS and watchOS. No dependencies. (Linux servers: use the REST API directly; [linkyhub-webhooks-swift](https://github.com/linky-hub/linkyhub-webhooks-swift) runs on Linux.)

The API classes and models are generated from the
[OpenAPI spec](https://github.com/linky-hub/linkyhub-openapi). `LinkyHub` is a small hand-written
entry point that adds auth, a base URL override and retries.

## Install

```swift
// Package.swift
dependencies: [
    .package(url: "https://github.com/linky-hub/linkyhub-swift.git", from: "0.1.0"),
],
targets: [
    .target(name: "MyApp", dependencies: [.product(name: "LinkyHub", package: "linkyhub-swift")]),
]
```

In Xcode: File, Add Package Dependencies, `https://github.com/linky-hub/linkyhub-swift`.

## Quick start

```swift
import LinkyHub

let hub = LinkyHub(apiKey: ProcessInfo.processInfo.environment["LINKYHUB_API_KEY"]!) // a personal API key

// Who am I?
let me = try await ProfileAPI.profileGet(apiConfiguration: hub.configuration)
print(me.data.username ?? "")

// Short links
let links = try await LinksAPI.linksList(apiConfiguration: hub.configuration)
print(links.data.count)
_ = try await LinksAPI.linksCreate(
    linksCreateRequest: LinksCreateRequest(destination: "https://example.com"),
    apiConfiguration: hub.configuration
)
```

Every operation in the spec is a static method on the API class for its tag (`OrdersAPI`, `ProductsAPI`, ...),
named after its `operationId` (`orders.list` becomes `ordersList`). See [docs/](docs).

### Acting for a creator (OAuth)

Apps get access tokens from Atlas (OAuth 2.1 with PKCE). Pass the creator's token instead of an API key:

```swift
let hub = LinkyHub(accessToken: accessToken)
```

### Options

```swift
LinkyHub(apiKey: key,
         baseURL: "https://staging.example.com/api/v3", // default https://linkyhub.net/api/v3
         maxRetries: 5)                                  // default 3, 0 turns retries off
```

Retries: `429` is retried after `Retry-After`; `5xx` is retried with exponential backoff for
`GET`, `HEAD`, `PUT`, `DELETE` and for any request carrying an `Idempotency-Key` header.

### Errors

Calls throw `ErrorResponse.error(status, data, response, error)`; `data` holds
`{"error": "...", "message": "..."}`. Branch on `error` (`insufficient_scope`, `not_found`, `rate_limited`, ...).

## Webhooks

Verify webhook deliveries with [linkyhub-webhooks-swift](https://github.com/linky-hub/linkyhub-webhooks-swift).

## Regenerating

```bash
./scripts/regenerate.sh   # needs Node and a JDK; fetches the latest spec, regenerates the generated sources and docs/
swift test
```

## License

MIT
