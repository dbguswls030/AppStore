public protocol SearchKeywordRepository {
    func saveSearchKeyword(keyword: String)
    func fetchSearchedKeywords() -> [String]
}
