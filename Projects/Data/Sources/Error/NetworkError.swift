enum NetworkError: Error {
    case networkError
    case invaildURL
    case decodingError
    case encodingError
    case serverError(String)
}
