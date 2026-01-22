import Domain

public protocol DIContainer {
    func makeSearchSoftwareUseCase() -> SearchSoftwareUseCase
}
