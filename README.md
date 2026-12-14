# Buckshot Roulette Mobile — bản Việt hóa không chính thức

Dự án cộng đồng đưa **Buckshot Roulette** lên Android, bổ sung giao diện tiếng Việt, menu hack chơi đơn và các tối ưu dành cho điện thoại. Dự án dựa trên mã nguồn `buckshot-decomp-private` của [@uncreativeCultist](https://github.com/uncreativeCultist), không liên kết với hoặc được nhà phát triển Buckshot Roulette xác nhận.

## Tải bản v.1.2

**APK Android ARM64:** [Tải Buckshot-Roulette-Mobile.apk](https://github.com/Tienkj/gamexin/releases/download/v.1.2/Buckshot-Roulette-Mobile.apk)

Trang phát hành: [GitHub Releases](https://github.com/Tienkj/gamexin/releases/tag/v.1.2)

APK được build bằng Godot 4.3 và GitHub Actions. Để cài, tải APK về điện thoại, cho phép cài ứng dụng từ nguồn bạn đã tải file, rồi mở APK. Có thể cài đè lên bản cùng ứng dụng để giữ dữ liệu đã lưu.

## Nội dung bản v.1.2

### Việt hóa

- Thêm bản dịch tiếng Việt cho nhiều nhãn giao diện, menu, lời thoại, thông báo, vật phẩm và thống kê.
- Đặt tiếng Việt làm ngôn ngữ mặc định và thêm lựa chọn **TIẾNG VIỆT** trong phần chọn ngôn ngữ.
- Thêm phông chữ dự phòng có dấu tiếng Việt cho các kiểu chữ trong game.
- Chuyển thiết lập ngôn ngữ cũ từ tiếng Anh sang tiếng Việt một lần; lựa chọn ngôn ngữ đã lưu của người chơi được giữ nguyên.
- Phần Việt hóa chưa bao phủ toàn bộ văn bản trong game; một số màn hình hoặc câu chữ vẫn có thể hiện tiếng Anh.

### Menu hack chơi đơn

Nút **HACK** nằm ở góc trên bên phải. Menu có các thao tác:

- Xem toàn bộ băng đạn và biết viên tiếp theo.
- Ép viên tiếp theo thành đạn rỗng hoặc đạn thật.
- Hồi đầy máu người chơi.
- Thêm tối đa ba lượt nhặt vật phẩm ở vòng kế tiếp.
- Hạ nhà cái.

Trên máy tính, menu cũng có thể bật/tắt bằng **F6**. Một số thao tác chỉ có tác dụng khi vòng chơi hoặc băng đạn tương ứng đang hoạt động.

### Tối ưu cho điện thoại

- Dùng renderer Mobile của Godot; giảm tỷ lệ dựng hình 3D xuống 0,65 và kích thước bản đồ bóng mobile xuống 256.
- Tắt bóng động từ đèn Omni và Spot trên mobile; giữ cấu hình bóng của đèn hướng ở độ phân giải thấp hơn.
- Giảm số hạt GPU còn 60% trên mobile để hạn chế tải khi có nhiều hiệu ứng.
- Gộp hiệu ứng vignette và posterization vào một lượt xử lý hậu kỳ, đồng thời tắt lượt posterization trùng lặp.
- Lưu tham chiếu bộ sinh đạn trong menu hack thay vì tìm lại liên tục; bỏ một số vòng `_process` rỗng không làm việc.

### Sửa tương thích Android

- Kiểm tra Steam singleton trước khi truy cập. Nếu Steam/GodotSteam không có trên thiết bị, các lời gọi achievement và leaderboard được bỏ qua an toàn thay vì làm lỗi biên dịch hoặc lỗi runtime.
- Chuyển việc ghép shader mobile sang tín hiệu `SceneTree.node_added`, tương thích với Godot 4.3.

## Kiểm tra hiệu năng

Bản tối ưu đã được cài và chạy trên **Xiaomi 14T, Android 16**. Bộ đếm frame của lớp SurfaceView ghi nhận khoảng **59,8 FPS** trong cảnh nhà tắm mở đầu có nhiều hiệu ứng hạt. FPS thực tế thay đổi theo cảnh, thiết bị, nhiệt độ và thiết lập hệ thống; con số này không phải cam kết cho mọi máy.

Việc giảm tỷ lệ dựng hình, bóng đổ và hạt có thể làm hình ảnh mềm hơn hoặc giảm chi tiết hiệu ứng trên điện thoại.

## Giới hạn đã biết

- Bản Việt hóa còn thiếu một số văn bản.
- Bản Android hiện không kèm thư viện GodotSteam cho Android, nên achievement và leaderboard của Steam không hoạt động. Các phần chơi còn lại vẫn chạy khi Steam không khả dụng.
- Bản APK phát hành qua GitHub dành cho cài đặt thủ công; không phải gói đã ký bằng khóa phát hành của Google Play.

## Tự build APK

1. Cài Godot 4.3 và Android export templates đúng phiên bản.
2. Cài Android SDK và cấu hình đường dẫn trong Godot.
3. Clone repository và lấy các tài nguyên Git LFS:

   ```sh
   git lfs install
   git clone https://github.com/Tienkj/gamexin.git
   cd gamexin
   git lfs pull
   ```

4. Mở `project.godot` trong Godot, chọn preset Android ARM64 và export APK. Workflow **Build Android APK** trong GitHub Actions cũng tự build khi có thay đổi trên nhánh `main`.

## Ghi công và bản quyền

Đây là bản port/Việt hóa không chính thức. Mọi quyền đối với Buckshot Roulette thuộc về nhà phát triển gốc, Mike Klubnika. Các thành phần và tài nguyên từ dự án nguồn vẫn thuộc chủ sở hữu tương ứng. Nếu thích trò chơi, hãy mua bản chính thức để ủng hộ tác giả.
