final class DefaultSaveSearchKeywordUseCase: SaveSearchKeywordUseCase {
    let repository: SearchKeywordRepository

    init(repository: SearchKeywordRepository) {
        self.repository = repository
    }

    func execute(keyword: String) {
        repository.saveSearchKeyword(keyword: keyword)
    }
}
