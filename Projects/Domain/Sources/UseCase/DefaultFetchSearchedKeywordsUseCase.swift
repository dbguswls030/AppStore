final class DefaultFetchSearchedKeywordsUseCase: FetchSearchedKeywordsUseCase {
    let repository: SearchKeywordRepository

    init(repository: SearchKeywordRepository) {
        self.repository = repository
    }

    func execute() -> [String] {
        repository.fetchSearchedKeywords()
    }
}
