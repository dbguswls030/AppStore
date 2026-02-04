import Domain

public protocol DataFactory {
    func makeSoftRepository() -> SoftwareRepository
    func makeSearchKeywordRepository() -> SearchKeywordRepository
}
