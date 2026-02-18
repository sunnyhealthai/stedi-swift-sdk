import Foundation

/// Errors thrown by the Stedi Healthcare Eligibility client.
public enum StediError: Error, Sendable {
    /// Invalid or missing API key configuration.
    case invalidConfiguration(String)

    /// HTTP or transport error (e.g. no connection, timeout).
    case transport(Error)

    /// API returned a non-success HTTP status.
    case httpStatus(Int, Data?)

    /// Response body could not be decoded as the expected type.
    case decoding(Error)

    /// A human-readable description for logging or UI.
    public var localizedDescription: String {
        switch self {
        case .invalidConfiguration(let message):
            return "Stedi configuration error: \(message)"
        case .transport(let error):
            return "Network error: \(error.localizedDescription)"
        case .httpStatus(let code, _):
            return "Stedi API returned HTTP \(code)"
        case .decoding(let error):
            return "Failed to decode response: \(error.localizedDescription)"
        }
    }
}
