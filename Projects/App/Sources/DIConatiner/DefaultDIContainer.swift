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
        let repository = dataFactory.makeDefaultSoftRepository()
        let useCase = domainFactory.makeSearchSoftwareUseCase(repository: repository)
        return useCase
    }
}
