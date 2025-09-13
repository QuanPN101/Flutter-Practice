import 'package:flutter/material.dart';

class Pageviewinfo {
  late Color avt;
  late String title;
  late String context;
  Pageviewinfo(this.avt, this.title, this.context);
}

//MOCK DATA
var listPageViewMeeting = [
  Pageviewinfo(
      Colors.blueAccent,
      "Miền Trung mưa trắng trời, nhiều nơi chìm trong biển nước",
      "Ghi nhận của PV Báo Điện tử VTC News, một số trục đường chính và đường thôn xóm ở huyện Hải Lăng bị ngập từ 0,3 mét, nơi sâu nhất trên 1,5 mét khiến giao thông đi lại gặp nhiều khó khăn. Tại xã Hải Chánh (huyện Hải Lăng) 32 hộ dân với 62 nhân khẩu sinh sống tại những vùng thấp trũng của xã phải di dời đến các nhà cao hơn để tránh lũ."),
  Pageviewinfo(Colors.yellow, "Thừa Thiên - Huế",
      "Tại Thừa Thiên - Huế, số liệu đo được của Đài Khí tượng thuỷ văn tỉnh này cho thấy, lượng mưa từ 7h ngày 3/11 đến 10h ngày 5/11 ở vùng núi phổ biến từ 60-200mm, có nơi trên 200mm; vùng đồng bằng và ven biển phổ biến 200-370mm; có nơi cao hơn như đỉnh Bạnh Mã (huyện Phú Lộc) 477mm; mưa tập trung ở khu vực đồng bằng, ven biển."),
  Pageviewinfo(Colors.red, "Đà Nẵng",
      "Mưa lớn khiến nhiều tuyến đường tại các thôn, xã ở vùng thấp trũng của huyện Phú Lộc bắt đầu ngập sâu, lực lượng chức năng phải dựng rào chắn, căng dây để cảnh báo người dân và phương tiện không đi lại. Tại thôn Thủy Cam (xã Lộc Thuỷ), nước lũ lên nhanh gây lụt lớn, người dân vùng nguy hiểm phải đội mưa mang đồ đi tránh lũ."),
  Pageviewinfo(Colors.orange, "Quảng Nam",
      "Trong khi đó, tại Quảng Nam, Đài Khí tượng thủy văn tỉnh này cho biết, trong 24 giờ qua (từ 11h ngày 4/11 đến 11h ngày 5/11), trên địa bàn tỉnh đã có mưa vừa, mưa to, có nơi mưa rất to như: Bình Dương 133,4mm, Thăng Bình 124,6mm (Thăng Bình); cầu Hương An 119,2mm; Đại Hiệp 236,2mm, Ái Nghĩa 170,2mm (Đại Lộc); Điện Hồng 156mm, đập Hà Thanh 120,2mm (thị xã Điện Bàn); Giao Thủy 128,2mm, Đầu mối hồ Thạch Bàn 110,8mm (Duy Xuyên); Hội An 121,2mm (TP Hội An)."),
  Pageviewinfo(Colors.orange, "Hà Tĩnh",
      "Từ ngày 4/11-5/11, tỉnh Hà Tĩnh xảy ra mưa lớn, nước ở thượng nguồn đổ về gây ngập cục bộ một số vùng ở xã Kỳ Sơn (huyện Kỳ Anh), giao thông bị chia cắt cục bộ."),
];
