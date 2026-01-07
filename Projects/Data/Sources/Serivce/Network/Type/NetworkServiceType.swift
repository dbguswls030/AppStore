enum NetworkServiceType {
    case fetchSearchResult(keyword: String)
}

extension NetworkServiceType {
    var baseURL: String {
        "https://itunes.apple.com"
    }
    
    var path: String {
        switch self {
        case .fetchSearchResult: "/path"
        }
    }
    
    var query: [String: String] {
        switch self {
        case .fetchSearchResult(let keyword):
            [
                "term": keyword,
                "media": "software",
                "entity": "software",
                "country": "kr",
                "lang": "ko_kr",
                "limit": "10",
            ]
        }
    }
}
