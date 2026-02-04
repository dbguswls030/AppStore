public protocol DomainFactory {
    func makeSearchSoftwareUseCase(repository: SoftwareRepository) -> SearchSoftwareUseCase
    func makeSaveSearchKeywordUseCase(repository: SearchKeywordRepository) -> SaveSearchKeywordUseCase
    func makeFetchSearchedKeywordsUseCase(repository: SearchKeywordRepository) -> FetchSearchedKeywordsUseCase
}
