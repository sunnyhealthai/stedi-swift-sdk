// Stedi Healthcare Eligibility API client.
// Real-time 270/271 eligibility checks via Stedi's JSON endpoint.
// See: https://www.stedi.com/docs/api-reference/post-healthcare-eligibility

import Foundation

/// Base URL for Stedi Healthcare API (eligibility, etc.).
/// You can override this for testing or regional endpoints.
public let stediHealthcareDefaultBaseURL = URL(string: "https://healthcare.us.stedi.com")!

/// Path for the real-time eligibility check (JSON) endpoint.
public let stediEligibilityPath = "/change/medicalnetwork/eligibility/v3"

// MARK: - Stedi Client

/// Client for Stedi's Healthcare Eligibility API.
/// Thread-safe: use a single instance and call `checkEligibility` from any context.
public final class StediClient: Sendable {

    private let apiKey: String
    private let baseURL: URL
    private let session: URLSession
    private let encoder: JSONEncoder
    private let decoder: JSONDecoder

    /// Creates a client with the given API key and optional base URL.
    /// - Parameters:
    ///   - apiKey: Your Stedi API key (passed in the `Authorization` header as the raw value).
    ///   - baseURL: Base URL for the Healthcare API; defaults to `https://healthcare.us.stedi.com`.
    ///   - session: Optional custom `URLSession` (e.g. for pinning or timeouts).
    public init(
        apiKey: String,
        baseURL: URL = stediHealthcareDefaultBaseURL,
        session: URLSession = .shared
    ) {
        let key = apiKey.trimmingCharacters(in: .whitespacesAndNewlines)
        if key.isEmpty {
            fatalError("StediHealthcareEligibility: API key cannot be empty")
        }
        self.apiKey = key
        self.baseURL = baseURL
        self.session = session
        self.encoder = JSONEncoder()
        self.decoder = JSONDecoder()
    }

    /// Performs a real-time 270/271 eligibility check.
    /// - Parameters:
    ///   - request: The eligibility check request (provider, subscriber, trading partner ID, and optional encounter/dependents).
    ///   - xForwardedFor: Optional. For CMS requests, a comma-separated list of upstream IP addresses per [CMS traceability](https://www.stedi.com/docs/healthcare/send-eligibility-checks#cms-traceability-requirements).
    /// - Returns: The eligibility response (check `errors` for payer AAA rejections).
    /// - Throws: `StediError` for configuration, transport, HTTP, or decoding failures.
    public func checkEligibility(
        _ request: EligibilityCheckRequestContent,
        xForwardedFor: String? = nil
    ) async throws -> EligibilityCheckResponseContent {
        guard let url = URL(string: stediEligibilityPath, relativeTo: baseURL) else {
            throw StediError.invalidConfiguration("Invalid base URL or path")
        }

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        // Stedi: pass API key as raw value in Authorization (or "Key <key>" for backwards compatibility).
        urlRequest.setValue(apiKey, forHTTPHeaderField: "Authorization")

        if let forwarded = xForwardedFor, !forwarded.isEmpty {
            urlRequest.setValue(forwarded, forHTTPHeaderField: "X-Forwarded-For")
        }

        do {
            urlRequest.httpBody = try encoder.encode(request)
        } catch {
            throw StediError.decoding(error)
        }

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(for: urlRequest)
        } catch {
            throw StediError.transport(error)
        }

        guard let http = response as? HTTPURLResponse else {
            throw StediError.httpStatus(0, data)
        }

        guard (200 ..< 300).contains(http.statusCode) else {
            throw StediError.httpStatus(http.statusCode, data)
        }

        do {
            return try decoder.decode(EligibilityCheckResponseContent.self, from: data)
        } catch {
            throw StediError.decoding(error)
        }
    }
}
