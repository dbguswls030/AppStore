import Domain
import Foundation

final class DefaultSearchKeywordRepository: SearchKeywordRepository {
    private let userDefaultsService: UserDefaultsService

    init(userDefaultsService: UserDefaultsService) {
        self.userDefaultsService = userDefaultsService
    }

    func saveSearchKeyword(keyword: String) {
        var keywords: [String] = userDefaultsService.read(.saveSearchKeyword) ?? []
        if !keywords.contains(keyword) {
            keywords.append(keyword)
            userDefaultsService.write(value: keywords, .saveSearchKeyword)
        }
    }

    func fetchSearchedKeywords() -> [String] {
        let keywords: [String] = userDefaultsService.read(.fetchSearchedKeywords) ?? []
        return keywords
    }
}
