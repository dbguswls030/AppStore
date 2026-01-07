import Domain
import Foundation

struct SoftwareDTOs: Codable {
    let resultCount: Int
    let results: [SoftwareDTO]
}

struct SoftwareDTO: Codable {
    let artworkUrl60: String
    let artworkUrl100: String
    let artworkUrl512: String
    let trackName: String
    let averageUserRating: Float
    let userRatingCount: Int
    let genres: [String]
    let artistName: String
    let description: String
    let trackContentRating: String
    let languageCodesISO2A: [String]
    let currentVersionReleaseDate: String
    let releaseNotes: String
    let screenshotUrls: [String]
    let ipadScreenshotUrls: [String]
    
    func toEntity() -> SoftwareEntity {
        SoftwareEntity(
            appIcon: artworkUrl512,
            name: trackName,
            appRatingStar: averageUserRating,
            userRatingCount: userRatingCount,
            genres: genres,
            artistName: description,
            description: trackContentRating,
            trackContentRating: trackContentRating,
            languageCodes: languageCodesISO2A,
            currentVersionReleaseDate: currentVersionReleaseDate,
            releaseNotes: releaseNotes,
            screenshotUrls: screenshotUrls,
            ipadScreenshotUrls: ipadScreenshotUrls
        )
    }
}
