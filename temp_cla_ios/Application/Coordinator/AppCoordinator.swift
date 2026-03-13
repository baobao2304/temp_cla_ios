//import UIKit
//
//final class AppCoordinator: Coordinator {
//    var navigationController: UINavigationController
//    var childCoordinators: [Coordinator] = []
//    
//    private let appDIContainer: AppDIContainer
//    
//    init(navigationController: UINavigationController, appDIContainer: AppDIContainer) {
//        self.navigationController = navigationController
//        self.appDIContainer = appDIContainer
//    }
//    
//    func start() {
//        // Kiểm tra logic khởi tạo (VD: Check user token để điều hướng)
//        let isLoggedIn = true // Giả lập trạng thái login
//        
//        if isLoggedIn {
//            showHomeFlow()
//        } else {
//            showLoginFlow()
//        }
//    }
//    
//    private func showHomeFlow() {
//        // Nhờ DI Container tạo giùm View Controller
//        let homeVC = appDIContainer.makeHomeViewController()
//        navigationController.setViewControllers([homeVC], animated: false)
//    }
//    
//    private func showLoginFlow() {
//        // Tương tự, gọi hàm từ appDIContainer để tạo LoginVC
//        // let loginVC = appDIContainer.makeLoginViewController()
//        // navigationController.setViewControllers([loginVC], animated: false)
//    }
//}
