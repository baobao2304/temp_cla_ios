import UIKit

final class AppDIContainer {
    
    // MARK: - Core Dependencies
    // Khởi tạo các service dùng chung ở đây (Network, Local Storage...)
    // lazy var networkService = DefaultNetworkService()
    // lazy var coreDataStorage = CoreDataStorage.shared
    
    init() {
        // Cấu hình ban đầu nếu cần
    }
    
    // MARK: - Module Factories
    // Ví dụ: Hàm tạo Home Module
    // Trong thực tế, bạn có thể tạo HomeDIContainer riêng biệt nếu logic quá lớn
    @MainActor
    func makeHomeView() -> HomeView {
        // 1. Data
        let userRepository = DefaultUserRepository()
        // 2. Domain
        let fetchUsersUseCase = FetchUsersUseCase(userRepository: userRepository)
        // 3. Presentation
        let homeViewModel = HomeViewModel(fetchUsersUseCase: fetchUsersUseCase)
        
        return HomeView(viewModel: homeViewModel)
    }
}