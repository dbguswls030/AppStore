import Domain

public final class DefaultDataFactory: DataFactory {
    let networkService: NetworkService
    let userDefaultService: UserDefaultsService

    public init() {
        networkService = NetworkService()
        userDefaultService = UserDefaultsService()
    }

    public func makeSoftRepository() -> SoftwareRepository {
        DefaultSoftwareRepository(networkService: networkService)
    }

    public func makeSearchKeywordRepository() -> SearchKeywordRepository {
        DefaultSearchKeywordRepository(userDefaultsService: userDefaultService)
    }
}
