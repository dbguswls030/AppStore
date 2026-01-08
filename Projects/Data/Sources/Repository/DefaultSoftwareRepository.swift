import Domain
import Foundation

final class DefaultSoftwareRepository: SofewareRepository {
    let service: NetworkService

    init(service: NetworkService) {
        self.service = service
    }

    func fetchSearchResult(keyword: String) async throws -> [SoftwareEntity] {
        guard let response: SoftwareDTOs = try await service.request(ItunesAPI.fetchSearchResult(keyword: keyword)) else {
            throw NetworkError.decodingError
        }
        return response.results.map {
            $0.toEntity()
        }
    }
}
