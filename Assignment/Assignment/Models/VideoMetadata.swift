//
//  VideoMetadata.swift
//  Assignment
//
//  Created by Ahmad Qureshi on 22/09/25.
//

import Foundation

struct VideoMetadata: Codable {
    let version: String
    let trackIds: TrackIds
    let video: Video
}

struct TrackIds: Codable {
    let nextEpisode: Int
    let episodeSelector: Int
}

struct Video: Codable {
    let title: String
    let synopsis: String
    let matchScore: MatchScore
    let rating: String?
    let artwork: [MediaAsset]
    let boxart: [MediaAsset]
    let storyart: [MediaAsset]
    let type: String
    let unifiedEntityId: String
    let id: Int
    let userRating: UserRating
    let skipMarkers: SkipMarkers
    let currentEpisode: Int?
    let hiddenEpisodeNumbers: Bool
    let requiresAdultVerification: Bool
    let requiresPin: Bool
    let requiresPreReleasePin: Bool
    let seasons: [Season]
}

struct MatchScore: Codable {
    let isNewForPvr: Bool
    let computeId: String
    let trackingInfo: TrackingInfo
}

struct TrackingInfo: Codable {
    let matchScore: String
    let tooNewForMatchScore: String
    let matchRequestId: String
}

struct MediaAsset: Codable {
    let w: Int
    let h: Int
    let url: String
}

struct UserRating: Codable {
    let type: String
    let userRating: Int
}

struct SkipMarkers: Codable {
    let credit: TimeRange
    let recap: TimeRange
}

struct TimeRange: Codable {
    let start: Int?
    let end: Int?
}

struct Season: Codable {
    let year: Int
    let shortName: String
    let longName: String
    let hiddenEpisodeNumbers: Bool
    let title: String
    let id: Int
    let seq: Int
    let episodes: [Episode]
}

struct Episode: Codable {
    let start: Int
    let end: Int
    let synopsis: String
    let episodeId: Int
    let liveEvent: LiveEvent
    let taglineMessages: TaglineMessages
    let requiresAdultVerification: Bool
    let requiresPin: Bool
    let requiresPreReleasePin: Bool
    let creditsOffset: Int
    let runtime: Int
    let displayRuntime: Int
    let watchedToEndOffset: Int
    let autoplayable: Bool
    let title: String
    let id: Int
    let bookmark: Bookmark?
    let skipMarkers: SkipMarkers
    let hd: Bool
    let thumbs: [MediaAsset]
    let stills: [MediaAsset]
    let seq: Int
    let hiddenEpisodeNumbers: Bool
}

struct LiveEvent: Codable {
    let hasLiveEvent: Bool
}

struct TaglineMessages: Codable {
    let tagline: String
    let classification: String
}

struct Bookmark: Codable {
    let watchedDate: Int
    let offset: Int
}

