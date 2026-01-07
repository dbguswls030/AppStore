enum NetworkError: Error {
    case networkError
    case invaildURL
    case decodingError
    case serverError(String)
}
