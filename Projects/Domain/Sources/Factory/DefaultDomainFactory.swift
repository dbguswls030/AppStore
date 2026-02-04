public final class DefaultDomainFactory: DomainFactory {
    public init() {}

    public func makeSearchSoftwareUseCase(repository: SoftwareRepository) -> SearchSoftwareUseCase {
        DefaultSearchSoftwareUseCase(repository: repository)
    }

    public func makeSaveSearchKeywordUseCase(repository: SearchKeywordRepository) -> SaveSearchKeywordUseCase {
        DefaultSaveSearchKeywordUseCase(repository: repository)
    }

    public func makeFetchSearchedKeywordsUseCase(repository: SearchKeywordRepository) -> FetchSearchedKeywordsUseCase {
        DefaultFetchSearchedKeywordsUseCase(repository: repository)
    }
}
