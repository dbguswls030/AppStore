import ReactorKit

final class SearchDetailReactor: Reactor {
    enum action {}

    enum Mutation {}

    struct State {
        let softwareDisplay: SoftwareDisplay
    }

    var initialState: State

    init(softwareDisplay: SoftwareDisplay) {
        self.initialState = .init(softwareDisplay: softwareDisplay)
    }

    func mutate(action: action) -> [Mutation] {}

    func reduce(state: State, mutation: Mutation) -> State {}
}
