import SwiftUI

public final class NavigationManager<RouteType: Hashable>: ObservableObject {

    @Published public var path = NavigationPath()

    public init() {}

    public func navigate(_ route: RouteType) {
        path.append(route)
    }

    public func pop() {
        path.removeLast()
    }

    public func popToRoot() {
        path.removeLast(path.count)
    }
}
