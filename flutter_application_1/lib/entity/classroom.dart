class Classroom {
  late String id;
  late String subject;
  late String semester;
  late int totalStudent;
  late String bgURL;
  Classroom(this.id, this.subject, this.semester, this.totalStudent,
      {this.bgURL = ""});
}

String urlBg1 =
    "https://media.idownloadblog.com/wp-content/uploads/2024/09/iPhone-16-Natural-Titanium-wallpaper.jpeg";
String urlBg2 =
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_nJ7m8_2BvW3uAkr6KPlLym-qs-b4ZB6k2g&s";
String urlBg3 =
    "https://cdn.nguyenkimmall.com/images/companies/_1/hinh-nen-iphone-15-pro-4k-8.jpg";
var listClassroom = [
  Classroom("2024 - 2025.1.TIN2022.001", "LẬP TRÌNH ỨNG DỤNG DI ĐỘNG - NHÓM 01",
      "2024 - 2025.1", 50),
  Classroom("2024 - 2025.1.TIN2022.002", "LẬP TRÌNH ỨNG DỤNG DI ĐỘNG - NHÓM 02",
      "2024 - 2025.1", 51),
  Classroom("2024 - 2025.1.TIN2022.003", "LẬP TRÌNH ỨNG DỤNG DI ĐỘNG - NHÓM 03",
      "2024 - 2025.1", 52,
      bgURL: urlBg1),
  Classroom("2024 - 2025.1.TIN2022.004", "LẬP TRÌNH ỨNG DỤNG DI ĐỘNG - NHÓM 04",
      "2024 - 2025.1", 53,
      bgURL: urlBg2),
  Classroom("2024 - 2025.1.TIN2022.005", "LẬP TRÌNH ỨNG DỤNG DI ĐỘNG - NHÓM 05",
      "2024 - 2025.1", 54,
      bgURL: urlBg3),
];
