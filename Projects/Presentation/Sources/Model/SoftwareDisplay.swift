import Domain

struct SoftwareDisplay: Hashable {
    let appIcon: String
    let name: String
    let appRatingStar: Float
    let userRatingCount: String
    let genres: [String]
    let artistName: String
    let description: String
    let trackContentRating: String
    let languageCodes: [String]
    let currentVersionReleaseDate: String
    let releaseNotes: String
    let screenshotUrls: [String]
}

extension SoftwareDisplay {
    init(entity: SoftwareEntity) {
        appIcon = entity.appIcon
        name = entity.name
        appRatingStar = entity.appRatingStar
        userRatingCount = SoftwareDisplay.sanitizeUserRatingCount(userRatingCount: entity.userRatingCount)
        genres = entity.genres
        artistName = entity.artistName
        description = entity.description
        trackContentRating = entity.trackContentRating
        languageCodes = entity.languageCodes
        currentVersionReleaseDate = entity.currentVersionReleaseDate
        releaseNotes = entity.releaseNotes
        screenshotUrls = entity.screenshotUrls
    }

    private static func sanitizeUserRatingCount(userRatingCount: Int) -> String {
        var result = ""
        if userRatingCount >= 10000 {
            result += "\(userRatingCount / 10000)"
            if (userRatingCount % 10000) >= 1000 {
                result += ".\((userRatingCount % 10000) / 1000)"
            }
            result += "만"
        } else if userRatingCount >= 1000 {
            result += "\(userRatingCount / 1000)"
            if (userRatingCount % 1000) >= 100 {
                result += ".\((userRatingCount % 1000) / 100)"
            }
            result += "천"
        } else {
            result += "\(userRatingCount)"
        }
        return result
    }
}
