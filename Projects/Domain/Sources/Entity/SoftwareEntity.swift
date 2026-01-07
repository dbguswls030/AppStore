public struct SoftwareEntity {
    public init(
        appIcon: String,
        name: String,
        appRatingStar: Float,
        userRatingCount: Int,
        genres: [String],
        artistName: String,
        description: String,
        trackContentRating: String,
        languageCodes: [String],
        currentVersionReleaseDate: String,
        releaseNotes: String,
        screenshotUrls: [String],
        ipadScreenshotUrls: [String]
    ) {
        self.appIcon = appIcon
        self.name = name
        self.appRatingStar = appRatingStar
        self.userRatingCount = userRatingCount
        self.genres = genres
        self.artistName = artistName
        self.description = description
        self.trackContentRating = trackContentRating
        self.languageCodes = languageCodes
        self.currentVersionReleaseDate = currentVersionReleaseDate
        self.releaseNotes = releaseNotes
        self.screenshotUrls = screenshotUrls
        self.ipadScreenshotUrls = ipadScreenshotUrls
    }
    
    let appIcon: String
    let name: String
    let appRatingStar: Float
    let userRatingCount: Int
    let genres: [String]
    let artistName: String
    let description: String
    let trackContentRating: String
    let languageCodes: [String]
    let currentVersionReleaseDate: String
    let releaseNotes: String
    let screenshotUrls: [String]
    let ipadScreenshotUrls: [String]
}

