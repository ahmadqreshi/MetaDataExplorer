//
//  MetadataDetailView.swift
//  Assignment
//
//  Created by Ahmad Qureshi on 22/09/25.
//

import SwiftUI

struct MetadataDetailView: View {
    
    let metadata: VideoMetadata?
    
    
    private var url: String {
        metadata?.video.artwork.first?.url ?? ""
    }
    
    private var title: String {
        metadata?.video.title ?? ""
    }
    
    private var description: String {
        metadata?.video.synopsis ?? ""
    }
    
    
    var seriesAndSeasonInfo: String {
        var seasonNumber: String = ""
        var episodeNumber: String = ""
        let currentEpisodeId = metadata?.video.currentEpisode ?? 0
        if let season = metadata?.video.seasons {
            season.forEach { season in
                season.episodes.forEach { episode in
                    if episode.id == currentEpisodeId {
                        seasonNumber = "Season \(season.seq)"
                        episodeNumber = "Episode \(episode.seq)"
                    }
                }
            }
        }
        return seasonNumber + " : " +  episodeNumber
    }
    
    var episodeinfo: String {
        var episodeName = ""
        let currentEpisodeId = metadata?.video.currentEpisode ?? 0
        if let season = metadata?.video.seasons {
            season.forEach { season in
                season.episodes.forEach { episode in
                    if episode.id == currentEpisodeId {
                        episodeName = episode.title
                    }
                }
            }
        }
        return episodeName
    }
    
    
    
    var body: some View {
        VStack(alignment: .leading) {
            AsyncImage(url: URL(string: url)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.gray.opacity(0.3))
                    .overlay(
                        Image(systemName: "photo")
                            .foregroundColor(.gray)
                    )
            }
            .frame(height: 200)
            .frame(maxWidth: .infinity)
            .cornerRadius(8)
            
            Text(title)
                .bold()
                .padding(.bottom, 10)
            
            HStack(alignment: .firstTextBaseline) {
                Text(seriesAndSeasonInfo)
                    .font(.system(size: 12))
                    .bold()
                Text(episodeinfo)
                    .font(.system(size: 12))
            }
            .padding(.bottom, 20)
            
            
            Text(description)
                .font(.system(size: 12))
        }
    }
}

#Preview {
    MetadataDetailView(metadata: nil)
}
