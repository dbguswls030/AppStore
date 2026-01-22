import Domain
import ReactorKit

final class SearchViewModel: Reactor {
    enum Action {
        case tapSearchBar
        case tapBackground
    }

    enum Mutation {
        case updateIsSearchBarFocused(Bool)
    }

    struct State {
        var isSearchBarFocused = false
    }

    var initialState: State

    private let searchSoftwareUseCase: SearchSoftwareUseCase

    init(searchSoftwareUseCase: SearchSoftwareUseCase) {
        self.searchSoftwareUseCase = searchSoftwareUseCase
        initialState = State()
    }

    func mutate(action: Action) -> Observable<Mutation> {
        switch action {
        case .tapBackground:
            guard currentState.isSearchBarFocused != false else { return .empty() }
            return .just(.updateIsSearchBarFocused(false))
        case .tapSearchBar:
            guard currentState.isSearchBarFocused != true else { return .empty() }
            return .just(.updateIsSearchBarFocused(true))
        }
    }

    func reduce(state: State, mutation: Mutation) -> State {
        var newState = state
        switch mutation {
        case .updateIsSearchBarFocused(let value):
            newState.isSearchBarFocused = value
        }
        return newState
    }
}
