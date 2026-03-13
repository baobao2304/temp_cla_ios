import UIKit

// Protocol định nghĩa hành vi cơ bản của mọi Coordinator
public protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get set }
    var childCoordinators: [Coordinator] { get set }
    
    // Hàm bắt đầu luồng điều hướng
    func start()
}

// Extension giúp dễ dàng thêm/xoá child coordinator (tránh memory leak)
public extension Coordinator {
    func addChildCoordinator(_ coordinator: Coordinator) {
        childCoordinators.append(coordinator)
    }
    
    func removeChildCoordinator(_ coordinator: Coordinator) {
        childCoordinators = childCoordinators.filter { $0 !== coordinator }
    }
}