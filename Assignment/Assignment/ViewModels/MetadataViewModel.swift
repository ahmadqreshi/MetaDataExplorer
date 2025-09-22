//
//  MetadataViewModel.swift
//  Assignment
//
//  Created by Ahmad Qureshi on 22/09/25.
//

import Foundation
import Combine

class MetadataViewModel: ObservableObject {
    @Published var videoMetadata: VideoMetadata?
    @Published var isLoading = false
    @Published var searchText: String = ""
    @Published var errorMessage: String?
    private let metadataService: MetadataService
    private let authManager: AuthManager
    private var cancellables = Set<AnyCancellable>()
    
    init(metadataService: MetadataService, authManager: AuthManager) {
        self.metadataService = metadataService
        self.authManager = authManager
    }
    
    // MARK: - Public Methods
    func searchForVideo(videoId: String) {
        isLoading = true
        
        let publisher: AnyPublisher<VideoMetadata, APIError>
        publisher = metadataService.fetchMetadata(by: videoId)
        publisher
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.localizedDescription
                    }
                },
                receiveValue: { [weak self] metadata in
                    self?.videoMetadata = metadata
                }
            )
            .store(in: &cancellables)
    }
}
