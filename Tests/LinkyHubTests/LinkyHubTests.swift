import XCTest
@testable import LinkyHub
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

final class LinkyHubTests: XCTestCase {
    func testRetryDelayRules() {
        XCTAssertEqual(LinkyHub.retryDelay(status: 429, method: "POST", hasIdempotencyKey: false, retryAfter: "2", attempt: 0, maxRetries: 3), 2)
        XCTAssertEqual(LinkyHub.retryDelay(status: 503, method: "GET", hasIdempotencyKey: false, retryAfter: nil, attempt: 1, maxRetries: 3), 1)
        XCTAssertNil(LinkyHub.retryDelay(status: 503, method: "POST", hasIdempotencyKey: false, retryAfter: nil, attempt: 0, maxRetries: 3))
        XCTAssertNotNil(LinkyHub.retryDelay(status: 503, method: "POST", hasIdempotencyKey: true, retryAfter: nil, attempt: 0, maxRetries: 3))
        XCTAssertNil(LinkyHub.retryDelay(status: 429, method: "GET", hasIdempotencyKey: false, retryAfter: "1", attempt: 3, maxRetries: 3))
        XCTAssertNil(LinkyHub.retryDelay(status: 404, method: "GET", hasIdempotencyKey: false, retryAfter: nil, attempt: 0, maxRetries: 3))
        XCTAssertEqual(LinkyHub.retryDelay(status: 429, method: "GET", hasIdempotencyKey: false, retryAfter: "3600", attempt: 0, maxRetries: 3), 60)
    }

    func testConfiguration() {
        let hub = LinkyHub(apiKey: "lh_test", baseURL: "https://api.test/api/v3/")
        XCTAssertEqual(hub.configuration.basePath, "https://api.test/api/v3")
        XCTAssertEqual(hub.configuration.customHeaders["Authorization"], "Bearer lh_test")
        XCTAssertEqual(LinkyHub(accessToken: "at").configuration.basePath, "https://linkyhub.net/api/v3")
    }

    func testRetriesThenGivesUp() {
        let interceptor = RetryInterceptor(maxRetries: 1)
        let config = LinkyHubAPIConfiguration()
        let builder = ProfileAPI.profileGetWithRequestBuilder(apiConfiguration: config)
        var request = URLRequest(url: URL(string: "https://api.test/me")!)
        request.httpMethod = "GET"
        let res = HTTPURLResponse(url: request.url!, statusCode: 429, httpVersion: nil, headerFields: ["Retry-After": "0"])
        var results: [OpenAPIInterceptorRetry] = []
        for _ in 0..<2 {
            let done = expectation(description: "retry decision")
            interceptor.retry(urlRequest: request, urlSession: URLSession.shared, requestBuilder: builder, data: nil, response: res, error: URLError(.badServerResponse)) {
                results.append($0)
                done.fulfill()
            }
            wait(for: [done], timeout: 2)
        }
        XCTAssertEqual(results.map { "\($0)" }, ["retry", "dontRetry"])
    }
}
