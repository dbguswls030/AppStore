import UIKit

enum TabBarItem: String, CaseIterable {
    case today
    case game
    case app
    case arcade
    case search

    init?(index: Int) {
        switch index {
        case 0: self = .today
        case 1: self = .game
        case 2: self = .app
        case 3: self = .arcade
        case 4: self = .search
        default: self = .app
        }
    }

    var title: String {
        switch self {
        case .today: "투데이"
        case .game: "게임"
        case .app: "앱"
        case .arcade: "Arcade"
        case .search: "검색"
        }
    }

    var icon: UIImage? {
        switch self {
        case .today: UIImage(systemName: "doc.text.image")
        case .game: UIImage(systemName: "gamecontroller")
        case .app: UIImage(systemName: "square.3.layers.3d")
        case .arcade: UIImage(systemName: "arcade.stick")
        case .search: UIImage(systemName: "magnifyingglass")
        }
    }

    var tag: Int {
        switch self {
        case .today: 0
        case .game: 1
        case .app: 2
        case .arcade: 3
        case .search: 4
        }
    }
}
