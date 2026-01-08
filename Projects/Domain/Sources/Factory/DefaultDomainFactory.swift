public final class DefaultDomainFactory: DomainFactory {
    public init() {}

    public func makeSearchSoftwareUseCase(repository: SoftwareRepository) -> SearchSoftwareUseCase {
        DefaultSearchSoftwareUseCase(repository: repository)
    }
}
