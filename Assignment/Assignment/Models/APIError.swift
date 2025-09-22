//
//  APIError.swift
//  Assignment
//
//  Created by Ahmad Qureshi on 22/09/25.
//

import Foundation

enum APIError: Error, LocalizedError {
    case invalidURL
    case noData
    case decodingError
    case networkError(Error)
    case unauthorized
    case notFound
    case serverError(Int)
    case invalidCredentials
    case sessionExpired
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL provided"
        case .noData:
            return "No data received from server"
        case .decodingError:
            return "Failed to decode response data"
        case .networkError(let error):
            return "Network error: \(error.localizedDescription)"
        case .unauthorized:
            return "Unauthorized access. Please check your credentials."
        case .notFound:
            return "Video not found"
        case .serverError(let code):
            return "Server error with code: \(code)"
        case .invalidCredentials:
            return "Invalid credentials provided"
        case .sessionExpired:
            return "Session expired. Please login again."
        }
    }
}
