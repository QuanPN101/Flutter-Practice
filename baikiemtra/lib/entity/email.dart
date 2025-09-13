class Email {
  int id;
  String ten;
  String tieude;
  String noidung;
  String thongbao;
  String ngaygui;

  Email(
      {required this.id,
      required this.ten,
      required this.tieude,
      required this.noidung,
      required this.thongbao,
      required this.ngaygui});

  factory Email.fromJson(Map<String, dynamic> json) {
    return Email(
        id: json['id'] ?? 1,
        ten: json['ten'] ?? 'ANC',
        tieude: json['tieude'] ?? 'kjasd',
        noidung: json['noidung'] ?? 'ádasd',
        thongbao: json['thongbao'] ?? 'álkkd',
        ngaygui: json['ngaygui'] ?? 'alsjd');
  }
}

var listEmail = [
  Email(
      id: 1,
      ten: "Phan Nhật Quân (Lớp học)",
      tieude: 'Bài tập mới: Quản lý bán hàng',
      noidung: 'Bài tập mới: Quản lý bán hàng',
      thongbao: 'Cài đặt thông báo Lập trình ứng dụng di động',
      ngaygui: '19 thg 11'),
  Email(
      id: 2,
      ten: "Nguyễn Anh Tuấn (Lớp học)",
      tieude: 'Bài tập mới: Quản lý sinh viên và Quản lý sổ sách',
      noidung: 'Bài tập mới: Quản lý sinh viên và Quản lý sổ sách',
      thongbao: 'Cài đặt thông báo Lập trình ứng dụng web',
      ngaygui: '19 thg 11'),
  Email(
      id: 3,
      ten: "Dương Quốc Hoàng (Lớp học)",
      tieude: 'Bài tập mới: Quản lý kho hàng',
      noidung: 'Bài tập mới: Quản lý kho hàng',
      thongbao: 'Cài đặt thông báo Hệ thống thông tin',
      ngaygui: '20 thg 11'),
  Email(
      id: 4,
      ten: "Đỗ Thế Kiên (Lớp học)",
      tieude: 'Bài tập mới: Lập trình hướng đối tượng',
      noidung: 'Bài tập mới: Lập trình hướng đối tượng',
      thongbao: 'Cài đặt thông báo Cơ sở dữ liệu',
      ngaygui: '21 thg 11'),
  Email(
      id: 5,
      ten: "Lường Đức Thiện (Lớp học)",
      tieude: 'Bài tập mới: Thiết kế giao diện người dùng',
      noidung: 'Bài tập mới: Thiết kế giao diện người dùng',
      thongbao: 'Cài đặt thông báo Kỹ thuật phần mềm',
      ngaygui: '21 thg 11'),
  Email(
      id: 6,
      ten: "Nguyễn Hoàng Phong (Lớp học)",
      tieude: 'Bài tập mới: Lập trình mạng',
      noidung: 'Bài tập mới: Lập trình mạng',
      thongbao: 'Cài đặt thông báo Lập trình hệ thống',
      ngaygui: '22 thg 11'),
  Email(
      id: 7,
      ten: "Nguyễn Bá Mạnh (Lớp học)",
      tieude: 'Bài tập mới: Phân tích hệ thống',
      noidung: 'Bài tập mới: Phân tích hệ thống',
      thongbao: 'Cài đặt thông báo Hệ quản trị cơ sở dữ liệu',
      ngaygui: '23 thg 11'),
  Email(
      id: 8,
      ten: "Hoàng Thị Vân Yến (Lớp học)",
      tieude: 'Bài tập mới: Kỹ thuật lập trình',
      noidung: 'Bài tập mới: Kỹ thuật lập trình',
      thongbao: 'Cài đặt thông báo Lập trình Java',
      ngaygui: '24 thg 11'),
  Email(
      id: 9,
      ten: "Đỗ Khải (Lớp học)",
      tieude: 'Bài tập mới: Bảo mật hệ thống',
      noidung: 'Bài tập mới: Bảo mật hệ thống',
      thongbao: 'Cài đặt thông báo An toàn thông tin',
      ngaygui: '25 thg 11'),
  Email(
      id: 10,
      ten: "Phan Văn Kiên (Lớp học)",
      tieude: 'Bài tập mới: Phát triển ứng dụng web',
      noidung: 'Bài tập mới: Phát triển ứng dụng web',
      thongbao: 'Cài đặt thông báo Công nghệ web',
      ngaygui: '26 thg 11'),
];
