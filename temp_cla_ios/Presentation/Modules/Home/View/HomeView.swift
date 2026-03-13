import SwiftUI

public struct HomeView: View {
    
    // Lắng nghe các thay đổi từ ViewModel
    @StateObject private var viewModel: HomeViewModel
    
    // Inject ViewModel từ bên ngoài vào
    public init(viewModel: HomeViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    public var body: some View {
        NavigationView {
            ZStack {
                // 1. Trạng thái Loading
                if viewModel.isLoading && viewModel.users.isEmpty {
                    ProgressView("Đang tải dữ liệu...")
                } 
                // 2. Trạng thái Lỗi
                else if let errorMessage = viewModel.errorMessage {
                    VStack {
                        Text("Có lỗi xảy ra 😢")
                            .font(.headline)
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .multilineTextAlignment(.center)
                            .padding()
                        
                        Button("Thử lại") {
                            viewModel.loadUsers()
                        }
                        .buttonStyle(.borderedProminent)
                    }
                } 
                // 3. Trạng thái Hiển thị dữ liệu thành công
                else {
                    List(viewModel.users) { user in
                        HStack {
                            // Giả lập hiển thị Avatar
                            AsyncImage(url: user.avatarURL) { image in
                                image.resizable().scaledToFill()
                            } placeholder: {
                                Circle().fill(Color.gray.opacity(0.3))
                            }
                            .frame(width: 50, height: 50)
                            .clipShape(Circle())
                            
                            // Hiển thị thông tin user
                            VStack(alignment: .leading) {
                                Text(user.name)
                                    .font(.headline)
                                Text(user.email)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                    // Kéo để làm mới (Pull to refresh)
                    .refreshable {
                        viewModel.loadUsers()
                    }
                }
            }
            .navigationTitle("Người dùng")
            // Tự động load dữ liệu khi màn hình vừa hiện lên
            .onAppear {
                if viewModel.users.isEmpty {
                    viewModel.loadUsers()
                }
            }
        }
    }
}