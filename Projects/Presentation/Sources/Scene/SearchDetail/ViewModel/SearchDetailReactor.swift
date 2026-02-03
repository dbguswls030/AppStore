import ReactorKit

final class SearchDetailReactor: Reactor {
    enum action {
        case viewDidAppear
    }

    enum Mutation {
        case updateItems(source: SoftwareDisplay)
    }

    struct State {
        let softwareDisplay: SoftwareDisplay
        var items: [SearchDetailSectionItem] = []
    }

    var initialState: State

    init(softwareDisplay: SoftwareDisplay) {
        self.initialState = .init(softwareDisplay: softwareDisplay)
    }

    func mutate(action: action) -> Observable<Mutation> {
        switch action {
        case .viewDidAppear:
                .just(.updateItems(source: currentState.softwareDisplay))
        }
    }

    func reduce(state: State, mutation: Mutation) -> State {
        var newState = state
        switch mutation {
        case .updateItems(let display):
            let urls: [SearchDetailSectionItem] = display.screenshotUrls.map { .thumbnail($0) }
            newState.items.append(contentsOf: urls)
        }
        return newState
    }
}
