public protocol Coordinator: AnyObject {
    var parent: Coordinator? { get set }
    var child: [Coordinator] { get set }

    func start()
}
