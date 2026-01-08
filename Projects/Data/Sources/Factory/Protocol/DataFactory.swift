import Domain

public protocol DataFactory {
    func makeDefaultSoftRepository() -> SoftwareRepository
}
