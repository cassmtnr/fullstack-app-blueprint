import Foundation

// MARK: - Generic API Response

nonisolated struct APIResponse<T: Decodable>: Decodable {
    let success: Bool
    let data: T?
    let error: APIErrorDetails?
}

nonisolated struct APIErrorDetails: Decodable {
    let code: String
    let message: String
}

// MARK: - Status

nonisolated struct StatusResponse: Decodable {
    let status: String
    let version: String
    let environment: String
    let database: String
    let timestamp: String
}

// MARK: - Auth

nonisolated struct AppleAuthRequest: Encodable {
    let identityToken: String
    let fullName: String?
}

nonisolated struct RefreshRequest: Encodable {
    let refreshToken: String
}

nonisolated struct LogoutRequest: Encodable {
    let refreshToken: String
}

nonisolated struct AuthResponse: Decodable {
    let user: UserProfile
    let accessToken: String
    let refreshToken: String
    let expiresIn: Int
}

nonisolated struct TokenResponse: Decodable {
    let accessToken: String
    let refreshToken: String
    let expiresIn: Int
}

nonisolated struct UserProfile: Decodable {
    let id: String
    let email: String?
    let fullName: String?
    let createdAt: String?  // ISO 8601 string — kept as String to avoid dateDecodingStrategy complexity
}

nonisolated struct EmptyResponse: Decodable {}
