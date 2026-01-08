import Foundation

final class DefaultSearchSoftwareUseCase: SearchSoftwareUseCase {
    let repository: SoftwareRepository

    init(repository: SoftwareRepository) {
        self.repository = repository
    }

    func execute(keyword: String) async throws -> [SoftwareEntity] {
        try await repository.fetchSearchResult(keyword: keyword)
    }
}
