import Foundation

final class NetworkService {
    func request<T: Decodable>(_ type: NetworkServiceType) async throws -> T {
        var urlComponents = URLComponents(string: type.baseURL)
        urlComponents?.path = type.path
        
        if let queryParams = type.queryParameters, !queryParams.isEmpty {
            urlComponents?.queryItems = queryParams.map {
                URLQueryItem(
                    name: $0.key,
                    value: $0.value
                )
            }
        }
        
        guard let url = urlComponents?.url else {
            throw NetworkError.invaildURL
        }
        
        var request = URLRequest(url: url)
        
        request.httpMethod = type.method.rawValue
        type.header?.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        if let body = type.body {
            do {
                request.httpBody = try JSONEncoder().encode(body)
            } catch {
                throw NetworkError.encodingError
            }
        }
        
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.networkError
        }
        
        guard (200..<300).contains(httpResponse.statusCode) else {
            throw NetworkError.networkError
        }

        let decoder = JSONDecoder()
        
        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingError
        }
    }
}
