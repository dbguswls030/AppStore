import Foundation

final class UserDefaultsService {
    private let userDefaults: UserDefaults

    init(userDefualts: UserDefaults = .standard) {
        self.userDefaults = userDefualts
    }

    func write<T: Codable>(value: T, _ type: UserDefaultsServiceType) {
        do {
            let encoder = JSONEncoder()
            let data = try encoder.encode(value)
            userDefaults.set(data, forKey: type.key)
        } catch {
            print("Failed UserDefaults Set: \(error.localizedDescription)")
        }
    }

    func read<T: Codable>(_ type: UserDefaultsServiceType) -> T? {
        guard let data = userDefaults.data(forKey: type.key) else {
            return nil
        }

        do {
            let decoder = JSONDecoder()
            return try decoder.decode(T.self, from: data)
        } catch {
            print("Failed UserDefaults Read: \(error.localizedDescription)")
            return nil
        }
    }
}
