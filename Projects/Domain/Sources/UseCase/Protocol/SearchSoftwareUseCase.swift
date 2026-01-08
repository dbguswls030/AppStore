public protocol SearchSoftwareUseCase {
    func execute(keyword: String) async throws -> [SoftwareEntity]
}
