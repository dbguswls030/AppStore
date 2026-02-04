import Domain

public protocol DIContainer {
    func makeSearchSoftwareUseCase() -> SearchSoftwareUseCase
    func makeSaveSearchKeywordUseCase() -> SaveSearchKeywordUseCase
    func makeFetchSearchedKeywordsUseCase() -> FetchSearchedKeywordsUseCase
}
