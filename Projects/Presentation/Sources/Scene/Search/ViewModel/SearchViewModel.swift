import Domain
import Foundation

public final class SearchViewModel {
    private let searchSoftwareUseCase: SearchSoftwareUseCase

    public init(searchSoftwareUseCase: SearchSoftwareUseCase) {
        self.searchSoftwareUseCase = searchSoftwareUseCase
    }

    func search(keyword: String) async throws -> [SoftwareEntity] {
        try await searchSoftwareUseCase.execute(keyword: keyword)
    }
}
