import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

/// Entry point to the Linky Hub API.
///
/// ```swift
/// let hub = LinkyHub(apiKey: ProcessInfo.processInfo.environment["LINKYHUB_API_KEY"]!)
/// let me = try await ProfileAPI.profileGet(apiConfiguration: hub.configuration)
/// ```
public final class LinkyHub: Sendable {
    public static let defaultBaseURL = "https://linkyhub.net/api/v3"

    /// Pass as `apiConfiguration:` to any generated API call.
    public let configuration: LinkyHubAPIConfiguration

    /// - Parameters:
    ///   - apiKey: a personal API key (Dashboard, Developers, API keys).
    ///   - baseURL: defaults to https://linkyhub.net/api/v3.
    ///   - maxRetries: retries on 429 and 5xx; 0 turns retries off.
    public convenience init(apiKey: String, baseURL: String = LinkyHub.defaultBaseURL, maxRetries: Int = 3) {
        self.init(token: apiKey, baseURL: baseURL, maxRetries: maxRetries)
    }

    /// - Parameter accessToken: an OAuth access token from Atlas.
    public convenience init(accessToken: String, baseURL: String = LinkyHub.defaultBaseURL, maxRetries: Int = 3) {
        self.init(token: accessToken, baseURL: baseURL, maxRetries: maxRetries)
    }

    private init(token: String, baseURL: String, maxRetries: Int) {
        var base = baseURL
        while base.hasSuffix("/") { base.removeLast() }
        configuration = LinkyHubAPIConfiguration(
            basePath: base,
            customHeaders: ["Authorization": "Bearer \(token)", "User-Agent": "linkyhub-swift"],
            interceptor: RetryInterceptor(maxRetries: maxRetries)
        )
    }

    /// How long to wait before retry `attempt` (0-based), or nil to give up.
    /// 429 is always retried (the request was refused); 5xx only when repeating it is safe.
    public static func retryDelay(status: Int, method: String, hasIdempotencyKey: Bool, retryAfter: String?, attempt: Int, maxRetries: Int) -> TimeInterval? {
        guard attempt < maxRetries else { return nil }
        let idempotent = ["GET", "HEAD", "OPTIONS", "PUT", "DELETE"].contains(method)
        guard status == 429 || (status >= 500 && (idempotent || hasIdempotencyKey)) else { return nil }
        if let ra = retryAfter, let secs = Int(ra.trimmingCharacters(in: .whitespaces)), secs >= 0 {
            return TimeInterval(min(secs, 60))
        }
        return min(0.5 * pow(2, Double(attempt)), 8)
    }
}

/// Retries 429 (after Retry-After) and 5xx (when repeating the request is safe).
public final class RetryInterceptor: OpenAPIInterceptor, @unchecked Sendable {
    private let maxRetries: Int
    private let lock = NSLock()
    // Attempts per in-flight request builder; weak keys drop entries when the request is done.
    // NSMapTable is Apple-only, so weak boxes keyed by identity; dead entries are pruned on each call.
    private struct Entry { weak var builder: AnyObject?; var count: Int }
    private var attempts: [ObjectIdentifier: Entry] = [:]

    public init(maxRetries: Int) {
        self.maxRetries = maxRetries
    }

    public func intercept<T>(urlRequest: URLRequest, urlSession: URLSessionProtocol, requestBuilder: RequestBuilder<T>, completion: @escaping (Result<URLRequest, Error>) -> Void) {
        completion(.success(urlRequest))
    }

    public func retry<T>(urlRequest: URLRequest, urlSession: URLSessionProtocol, requestBuilder: RequestBuilder<T>, data: Data?, response: URLResponse?, error: Error, completion: @escaping (OpenAPIInterceptorRetry) -> Void) {
        guard let http = response as? HTTPURLResponse else { return completion(.dontRetry) }
        lock.lock()
        attempts = attempts.filter { $0.value.builder != nil }
        let key = ObjectIdentifier(requestBuilder)
        let attempt = attempts[key].flatMap { $0.builder === requestBuilder ? $0.count : nil } ?? 0
        attempts[key] = Entry(builder: requestBuilder, count: attempt + 1)
        lock.unlock()
        guard let wait = LinkyHub.retryDelay(
            status: http.statusCode,
            method: urlRequest.httpMethod ?? "GET",
            hasIdempotencyKey: urlRequest.value(forHTTPHeaderField: "Idempotency-Key") != nil,
            retryAfter: http.value(forHTTPHeaderField: "Retry-After"),
            attempt: attempt,
            maxRetries: maxRetries
        ) else { return completion(.dontRetry) }
        nonisolated(unsafe) let done = completion
        DispatchQueue.global().asyncAfter(deadline: .now() + wait) { done(.retry) }
    }
}
