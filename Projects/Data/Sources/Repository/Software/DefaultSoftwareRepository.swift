import Domain
import Foundation

final class DefaultSoftwareRepository: SoftwareRepository {
    private let networkService: NetworkService

    init(networkService: NetworkService) {
        self.networkService = networkService
    }

    func fetchSearchResult(keyword: String) async throws -> [SoftwareEntity] {
        guard let response: SoftwareDTOs = try await networkService.request(ItunesAPI.fetchSearchResult(keyword: keyword)) else {
            throw NetworkError.decodingError
        }

        return response.results.map {
            $0.toEntity()
        }
    }
}
