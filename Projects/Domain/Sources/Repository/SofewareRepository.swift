public protocol SofewareRepository {
    func fetchSearchResult(keyword: String) async throws -> [SoftwareEntity]
}
