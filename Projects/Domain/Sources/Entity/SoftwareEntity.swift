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

    public let appIcon: String
    public let name: String
    public let appRatingStar: Float
    public let userRatingCount: Int
    public let genres: [String]
    public let artistName: String
    public let description: String
    public let trackContentRating: String
    public let languageCodes: [String]
    public let currentVersionReleaseDate: String
    public let releaseNotes: String
    public let screenshotUrls: [String]
    public let ipadScreenshotUrls: [String]
}
