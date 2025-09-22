//
//  MetadataService.swift
//  Assignment
//
//  Created by Ahmad Qureshi on 22/09/25.
//

import Foundation
import Combine

class MetadataService: ObservableObject {
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let authManager: AuthManager
    private var cancellables = Set<AnyCancellable>()
    
    private let baseURL = "https://www.netflix.com/nq/website/memberapi/release/metadata"

    
    init(authManager: AuthManager) {
        self.authManager = authManager
    }
    
    
    // MARK: - Public Methods
    func fetchMetadata(by videoID: String) -> AnyPublisher<VideoMetadata, APIError> {
        return fetchMetadata(videoId: videoID)
    }
    

    
    // MARK: - Private Methods
    private func fetchMetadata(videoId: String) -> AnyPublisher<VideoMetadata, APIError> {
        var components = URLComponents(string: baseURL)
        components?.queryItems = [
            URLQueryItem(name: "movieid", value: videoId),
            URLQueryItem(name: "imageFormat", value: "webp"),
            URLQueryItem(name: "withSize", value: "true"),
            URLQueryItem(name: "materialize", value: "true"),
            // _ param often used for cachebusting; optional
            URLQueryItem(name: "_", value: "\(Int(Date().timeIntervalSince1970 * 1000))")
        ]
        guard let url = components?.url else {
            return Fail<VideoMetadata, APIError>(error: APIError.invalidURL)
                .eraseToAnyPublisher()
        }
        
        
        
        let request = authManager.createAuthenticatedURLRequest(for: url)
        return performRequest(request)
    }

    
    private func performRequest(_ request: URLRequest) -> AnyPublisher<VideoMetadata, APIError> {
        
        return URLSession.shared.dataTaskPublisher(for: request)
            .map(\.data)
            .decode(type: VideoMetadata.self, decoder: JSONDecoder())
            .mapError { error in
                if error is DecodingError {
                    return APIError.decodingError
                } else {
                    return APIError.networkError(error)
                }
            }
            .eraseToAnyPublisher()
    }
}
