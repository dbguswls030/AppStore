import Domain
import Foundation
import ReactorKit

final class SearchReactor: Reactor {
    enum Action {
        case tapSearchBar
        case emptySearchBarText
        case tapSearchBarcancelButtonClicked
        case editSearchText(String)
        case tapSearchResultButton(String)
        case tapSearchResultItem(IndexPath)
    }

    enum Mutation {
        case updateIsSearchBarFocused(Bool)
        case updateSoftwareWithKeyword([String])
        case updateSoftwareDisplay([SoftwareDisplay])
    }

    struct State {
        var isSearchBarFocused = false
        var searchedKeywords: [String] = []
        var softwareDisplays: [SoftwareDisplay] = []
    }

    var initialState: State
    var showDetail: ((SoftwareDisplay) -> Void)?

    private let searchSoftwareUseCase: SearchSoftwareUseCase
    private let saveSearchKeywordUseCase: SaveSearchKeywordUseCase
    private let fetchSearchedKeywordsUseCase: FetchSearchedKeywordsUseCase

    init(
        searchSoftwareUseCase: SearchSoftwareUseCase,
        saveSearchKeywordUseCase: SaveSearchKeywordUseCase,
        fetchSearchedKeywordsUseCase: FetchSearchedKeywordsUseCase
    ) {
        self.searchSoftwareUseCase = searchSoftwareUseCase
        self.saveSearchKeywordUseCase = saveSearchKeywordUseCase
        self.fetchSearchedKeywordsUseCase = fetchSearchedKeywordsUseCase
        initialState = State()
    }

    func mutate(action: Action) -> Observable<Mutation> {
        switch action {
        case .tapSearchBar:
            guard currentState.isSearchBarFocused != true else { return .empty() }
            return .just(.updateIsSearchBarFocused(true))
        case .emptySearchBarText:
            let searchedKeywords = fetchSearchedKeywordsUseCase.execute()
            return .just(.updateSoftwareWithKeyword(searchedKeywords))
        case .tapSearchBarcancelButtonClicked:
            return .just(.updateIsSearchBarFocused(false))
        case .editSearchText(let keyword):
            return Observable.just(keyword)
                .debounce(.microseconds(300), scheduler: MainScheduler.instance)
                .flatMapLatest { [weak self] debouncedKeyword -> Observable<Mutation> in
                    guard let self else { return .empty() }
                    if debouncedKeyword.isEmpty {
                        return .just(.updateSoftwareWithKeyword([]))
                    }
                    return Observable<Mutation>.fromAsync {
                        let result = try await self.searchSoftwareUseCase.execute(keyword: debouncedKeyword)
                        return .updateSoftwareWithKeyword(result.map(\.name))
                    }
                    .catch { _ in
                        .just(.updateSoftwareWithKeyword([]))
                    }
                }
        case .tapSearchResultButton(let keyword):
            saveSearchKeywordUseCase.execute(keyword: keyword)
            return Observable<Mutation>.fromAsync { [weak self] in
                guard let self else { return .updateSoftwareDisplay([]) }
                let result = try await searchSoftwareUseCase.execute(keyword: keyword)
                let displays = result.map { SoftwareDisplay(entity: $0) }
                return .updateSoftwareDisplay(displays)
            }
            .catch { _ in
                // 오류 처리
                .just(.updateSoftwareDisplay([]))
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
        case .updateSoftwareWithKeyword(let titles):
            newState.searchedKeywords = titles
        case .updateSoftwareDisplay(let displays):
            newState.softwareDisplays = displays
            newState.isSearchBarFocused = false
            newState.searchedKeywords.removeAll()
        }
        return newState
    }
}
