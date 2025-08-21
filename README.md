# Ứng Dụng Thước Đo Trọng Lượng

Ứng dụng Flutter với giao diện thước đo hình bán nguyệt hiện đại và trực quan.

## Tính Năng

- **Thước đo hình bán nguyệt**: Hiển thị trọng lượng với thiết kế vòng cung đẹp mắt
- **Kim cố định**: Kim chỉ thẳng đứng ở giữa thước đo
- **Hiển thị 5 số**: Tối đa 5 giá trị được hiển thị cùng lúc
- **Số chính nổi bật**: Giá trị hiện tại được hiển thị to, đậm và nổi bật
- **Số phụ mờ**: Các giá trị khác được hiển thị nhỏ hơn và mờ để tạo chiều sâu
- **Điều khiển trực quan**: Slider và nút +/- để thay đổi giá trị
- **Thông tin chi tiết**: Card hiển thị thông tin phép đo với timestamp

## Kiến Trúc

Ứng dụng được xây dựng theo **Clean Architecture** với các layer:

### Domain Layer
- `WeightMeasurement`: Entity đại diện cho phép đo trọng lượng
- `ScaleRange`: Entity quản lý phạm vi hiển thị của thước đo
- `WeightState`: Model quản lý trạng thái ứng dụng
- `WeightRepository`: Interface cho repository

### Data Layer
- `WeightRepositoryImpl`: Implementation của repository

### Presentation Layer
- `WeightScalePage`: Trang chính hiển thị thước đo
- `SemicircularScale`: Widget vẽ thước đo hình bán nguyệt
- `WeightInfoCard`: Widget hiển thị thông tin chi tiết

## Cách Sử Dụng

1. **Thay đổi giá trị**: Sử dụng slider hoặc nút +/- để thay đổi trọng lượng
2. **Xem thông tin**: Tap vào card thông tin để xem chi tiết
3. **Phạm vi hiển thị**: Ứng dụng hiển thị 5 giá trị xung quanh giá trị hiện tại

## Thiết Kế UI/UX

- **Màu sắc**: Sử dụng palette xanh dương chuyên nghiệp
- **Typography**: Font Roboto cho khả năng đọc tốt
- **Shadow và elevation**: Tạo hiệu ứng chiều sâu
- **Responsive**: Tự động điều chỉnh theo kích thước màn hình
- **Material Design**: Tuân thủ nguyên tắc thiết kế Material

## Cài Đặt và Chạy

```bash
# Clone repository
git clone <repository-url>

# Di chuyển vào thư mục dự án
cd demo_weight_metric

# Cài đặt dependencies
flutter pub get

# Chạy ứng dụng
flutter run
```

## Cấu Trúc Thư Mục

```
lib/
├── data/
│   └── repositories/
│       └── weight_repository_impl.dart
├── domain/
│   ├── entities/
│   │   ├── weight_measurement.dart
│   │   └── scale_range.dart
│   ├── models/
│   │   └── weight_state.dart
│   └── repositories/
│       └── weight_repository.dart
├── presentation/
│   ├── pages/
│   │   └── weight_scale_page.dart
│   └── widgets/
│       ├── semicircular_scale.dart
│       └── weight_info_card.dart
└── main.dart
```

## Tính Năng Tương Lai

- [ ] Lưu trữ dữ liệu local với SQLite
- [ ] Đồng bộ với cloud storage
- [ ] Biểu đồ thống kê theo thời gian
- [ ] Cài đặt đơn vị đo (kg, lb, g)
- [ ] Chế độ tối (Dark mode)
- [ ] Đa ngôn ngữ
- [ ] Push notifications
- [ ] Export dữ liệu

## Đóng Góp

Mọi đóng góp đều được chào đón! Vui lòng tạo issue hoặc pull request.

## License

MIT License
