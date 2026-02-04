enum UserDefaultsServiceType {
    case saveSearchKeyword
    case fetchSearchedKeywords
}

extension UserDefaultsServiceType {
    var key: String {
        "AppStore"
    }
}
