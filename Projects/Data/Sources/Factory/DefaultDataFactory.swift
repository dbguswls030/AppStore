import Domain

public final class DefaultDataFactory: DataFactory {
    let networkService: NetworkService

    public init() {
        networkService = NetworkService()
    }

    public func makeDefaultSoftRepository() -> SoftwareRepository {
        DefaultSoftwareRepository(service: networkService)
    }
}
