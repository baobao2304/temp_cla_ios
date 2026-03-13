

import SwiftUI

@main
struct temp_cla_iosApp: App {
    
    // 1. Khởi tạo DI Container duy nhất cho toàn bộ App
    let appDIContainer = AppDIContainer()
    
    var body: some Scene {
        WindowGroup {
            // 2. Nhờ DI Container tạo ra màn hình Home và đặt làm Root View
            appDIContainer.makeHomeView()
        }
    }
}
