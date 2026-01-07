enum NetworkServiceType {
    case fetchSearchResult(keyword: String)
}

extension NetworkServiceType {
    var baseURL: String {
        "https://itunes.apple.com"
    }
    
    var path: String {
        switch self {
        case .fetchSearchResult: "/search"
        }
    }
    
    var method: HTTPMethod {
        switch self {
        case .fetchSearchResult: .get
        }
    }
    
    var queryParameters: [String: String]? {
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
    
    var body: Encodable? {
        switch self {
        case .fetchSearchResult: nil
        }
    }
    
    var header: [String: String]? {
        switch self {
        case .fetchSearchResult: ["Content-Type": "application/json"]
        }
    }
}
