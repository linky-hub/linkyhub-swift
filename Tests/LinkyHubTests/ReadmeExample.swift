import Foundation
import LinkyHub
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

// Compiled, never run: keeps the README quick start honest.
func readmeQuickStart() async throws {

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
}
