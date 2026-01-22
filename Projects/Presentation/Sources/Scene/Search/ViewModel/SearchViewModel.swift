import Domain
import Foundation
import ReactorKit

final class SearchViewModel: Reactor {
    enum Action {}

    enum Mutation {}

    struct State {}

    var initialState: State

    private let searchSoftwareUseCase: SearchSoftwareUseCase

    init(searchSoftwareUseCase: SearchSoftwareUseCase) {
        self.searchSoftwareUseCase = searchSoftwareUseCase
        initialState = State()
    }

    func mutate(action: Action) -> Observable<Mutation> {
        .empty()
    }

    func reduce(state: State, mutation: Mutation) -> State {
        state
    }

    func search(keyword: String) async throws -> [SoftwareEntity] {
        try await searchSoftwareUseCase.execute(keyword: keyword)
    }
}
