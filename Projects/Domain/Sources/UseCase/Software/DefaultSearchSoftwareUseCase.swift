import Foundation

final class DefaultSearchSoftwareUseCase: SearchSoftwareUseCase {
    let repository: SofewareRepository

    init(repository: SofewareRepository) {
        self.repository = repository
    }

    func execute(keyword: String) async throws -> [SoftwareEntity] {
        try await repository.fetchSearchResult(keyword: keyword)
    }
}
