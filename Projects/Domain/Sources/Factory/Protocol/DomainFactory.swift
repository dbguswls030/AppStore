public protocol DomainFactory {
    func makeSearchSoftwareUseCase(repository: SoftwareRepository) -> SearchSoftwareUseCase
}
