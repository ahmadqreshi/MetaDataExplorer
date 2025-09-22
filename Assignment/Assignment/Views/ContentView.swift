//
//  ContentView.swift
//  Assignment
//
//  Created by Ahmad Qureshi on 22/09/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var metadataService: MetadataService
    @StateObject private var viewModel: MetadataViewModel

    
    init() {
        let authManager = AuthManager()
        let metadataService = MetadataService(authManager: authManager)
        let viewModel = MetadataViewModel(metadataService: metadataService, authManager: authManager)
        
        _metadataService = StateObject(wrappedValue: metadataService)
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                HStack {
                    TextField("Enter Video Id", text: $viewModel.searchText)
                    
                    Button {
                        viewModel.videoMetadata = nil
                        viewModel.searchForVideo(videoId: viewModel.searchText)
                        
                    } label: {
                        Text("Search")
                            .foregroundColor(.white)
                            .padding(10)
                            .background {
                                RoundedRectangle(cornerRadius: 5)
                                    .fill(Color.blue)
                            }
                    }

                }
                .padding(.horizontal, 20)
                .padding(.vertical, 20)
                .frame(alignment: .top)
                
    
                
                if viewModel.isLoading {
                    VStack(spacing: 12) {
                        ProgressView()
                        Text("Fetching metadata...")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                }
                
                // Error Message
                if let errorMessage = viewModel.errorMessage {
                    VStack(spacing: 8) {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(.red)
                        Text(errorMessage)
                            .font(.caption)
                            .foregroundColor(.red)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                    .background(Color.red.opacity(0.1))
                    .cornerRadius(8)
                    .padding(.horizontal)
                }
                
                
                // Metadata Preview
                if let metadata = viewModel.videoMetadata {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Found Metadata")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        MetadataDetailView(metadata: metadata)
                        .padding(.horizontal)
                    }
                }
                
                Spacer()
                
            }
            .navigationTitle("Netflix Explorer")
        }
    }
}


#Preview {
    ContentView()
}
