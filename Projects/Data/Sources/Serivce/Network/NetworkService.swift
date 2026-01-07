import Foundation

final class NetworkService {
    func request<T: Decodable>(_ type: NetworkServiceType) async throws -> T {
        guard let url = URL(string: type.baseURL + type.path) else {
            throw NetworkError.invaildURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.networkError
        }

        let decoder = JSONDecoder()

        if !(200..<300).contains(httpResponse.statusCode) {
            throw NetworkError.networkError
        }

        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingError
        }
    }
}
