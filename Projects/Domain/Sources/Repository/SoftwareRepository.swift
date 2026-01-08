public protocol SoftwareRepository {
    func fetchSearchResult(keyword: String) async throws -> [SoftwareEntity]
}
