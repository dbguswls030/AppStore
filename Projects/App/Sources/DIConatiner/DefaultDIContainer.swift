import Data
import Domain
import Presentation

final class DefaultDIContainer: DIContainer {
    private let dataFactory: DataFactory
    private let domainFactory: DomainFactory

    init() {
        dataFactory = DefaultDataFactory()
        domainFactory = DefaultDomainFactory()
    }

    func makeSearchSoftwareUseCase() -> SearchSoftwareUseCase {
        let repository = dataFactory.makeSoftRepository()
        let useCase = domainFactory.makeSearchSoftwareUseCase(repository: repository)
        return useCase
    }

    func makeSaveSearchKeywordUseCase() -> SaveSearchKeywordUseCase {
        let repository = dataFactory.makeSearchKeywordRepository()
        let useCase = domainFactory.makeSaveSearchKeywordUseCase(repository: repository)
        return useCase
    }

    func makeFetchSearchedKeywordsUseCase() -> FetchSearchedKeywordsUseCase {
        let repository = dataFactory.makeSearchKeywordRepository()
        let useCase = domainFactory.makeFetchSearchedKeywordsUseCase(repository: repository)
        return useCase
    }
}
