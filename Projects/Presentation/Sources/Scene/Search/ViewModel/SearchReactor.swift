import Domain
import Foundation
import ReactorKit

final class SearchReactor: Reactor {
    enum Action {
        case tapSearchBar
        case editSearchText(String)
        case tapSearchResultButton(String)
        case tapSearchResultItem(IndexPath)
    }

    enum Mutation {
        case updateIsSearchBarFocused(Bool)
        case fetchSoftwareWithKeyword([String])
        case fetchSoftwareDisplay([SoftwareDisplay])
    }

    struct State {
        var isSearchBarFocused = false
        var isShowSearchTableView = false
        var searchedKeywords: [String] = []
        var softwareDisplays: [SoftwareDisplay] = []
    }

    var initialState: State
    var showDetail: ((SoftwareDisplay) -> Void)?

    private let searchSoftwareUseCase: SearchSoftwareUseCase

    init(searchSoftwareUseCase: SearchSoftwareUseCase) {
        self.searchSoftwareUseCase = searchSoftwareUseCase
        initialState = State()
    }

    func mutate(action: Action) -> Observable<Mutation> {
        switch action {
        case .tapSearchBar:
            guard currentState.isSearchBarFocused != true else { return .empty() }
            return .just(.updateIsSearchBarFocused(true))
        case .editSearchText(let keyword):
            return Observable.just(keyword)
                .debounce(.microseconds(300), scheduler: MainScheduler.instance)
                .flatMapLatest { [weak self] debouncedKeyword -> Observable<Mutation> in
                    guard let self else { return .empty() }
                    if debouncedKeyword.isEmpty {
                        return .just(.fetchSoftwareWithKeyword([]))
                    }
                    return Observable<Mutation>.fromAsync {
                        let result = try await self.searchSoftwareUseCase.execute(keyword: debouncedKeyword)
                        return .fetchSoftwareWithKeyword(result.map(\.name))
                    }
                    .catch { _ in
                        .just(.fetchSoftwareWithKeyword([]))
                    }
                }
        case .tapSearchResultButton(let keyword):
            return Observable<Mutation>.fromAsync { [weak self] in
                guard let self else { return .fetchSoftwareDisplay([]) }
                let result = try await searchSoftwareUseCase.execute(keyword: keyword)
                let displays = result.map { SoftwareDisplay(entity: $0) }
                return .fetchSoftwareDisplay(displays)
            }
            .catch { _ in
                // 오류 처리
                .just(.fetchSoftwareDisplay([]))
            }
        case .tapSearchResultItem(let index):
            showDetail?(currentState.softwareDisplays[index.item])
            return .empty()
        }
    }

    func reduce(state: State, mutation: Mutation) -> State {
        var newState = state
        switch mutation {
        case .updateIsSearchBarFocused(let value):
            newState.isSearchBarFocused = value
        case .fetchSoftwareWithKeyword(let titles):
            newState.searchedKeywords = titles
        case .fetchSoftwareDisplay(let displays):
            newState.softwareDisplays = displays
            newState.isSearchBarFocused = false
        }
        return newState
    }
}
