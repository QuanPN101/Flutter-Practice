import 'package:flutter/material.dart';

class MyShoppe extends StatefulWidget {
  const MyShoppe({super.key});

  @override
  State<MyShoppe> createState() => _MyShoppeState();
}

class _MyShoppeState extends State<MyShoppe> {
  int currentPage = 0;
  int selectIndex = 0;
  @override
  Widget build(BuildContext ctxt) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 244, 236),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Container(
          decoration: BoxDecoration(
              color: const Color.fromARGB(255, 228, 228, 228),
              borderRadius: BorderRadius.circular(5)),
          child: Padding(
            padding: const EdgeInsets.all(5.0),
            child: Row(
              children: [
                // Thanh tìm kiếm: icon, text, icon ở cuối
                Icon(Icons.search),
                SizedBox(width: 8), // Khoảng cách giữa icon và text
                Text(
                  'Tìm kiếm',
                  style: TextStyle(
                      fontSize: 15,
                      color: const Color.fromARGB(255, 97, 97, 97)),
                ),
                Spacer(), // Đẩy phần còn lại sang bên phải
                Icon(
                  Icons.camera_alt,
                  color: const Color.fromARGB(255, 88, 88, 88),
                ), // Icon ở cuối thanh tìm kiếm
              ],
            ),
          ),
        ),
        actions: [
          // Các icon khác
          IconButton(
            icon: Icon(
              Icons.shopping_cart_outlined,
              color: const Color.fromARGB(255, 255, 119, 109),
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(
              Icons.message_outlined,
              color: const Color.fromARGB(255, 255, 119, 109),
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Phần trên: Các trang có thể chuyển đổi
          Container(
            height: 200, // Chiều cao của phần trên
            child: PageView(
              onPageChanged: (index) {
                setState(() {
                  selectIndex = index;
                });
              },
              children: [
                Container(
                    child: Stack(
                  children: [
                    Expanded(child: MyPageView()),
                    Positioned(
                      bottom: 10,
                      left: 0,
                      right: 0,
                      child: Opacity(
                        opacity:
                            0.5, // Giá trị từ 0.0 (hoàn toàn trong suốt) đến 1.0 (hoàn toàn không mờ)
                        child: Indicator(10, currentPage),
                      ),
                    ),
                  ],
                ))
              ],
            ),
          ),
          // Phần giữa: Thanh giống như AppBar
          Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 139, 139, 139)
                        .withOpacity(0.5), // Màu đổ bóng và độ mờ
                    spreadRadius: 2, // Bán kính lan rộng của bóng
                    blurRadius: 5, // Độ mờ của bóng
                    offset: Offset(0, 3), // Độ lệch của bóng (x, y)
                  ),
                ],
              ),
              child: Container(
                padding: EdgeInsets.all(5),
                height: 50,
                child: Row(
                  children: [
                    // Cột 1: Chứa icon
                    Icon(
                      Icons.qr_code_outlined,
                      color: Colors.grey,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(3.0),
                      child: VerticalDivider(
                          width: 2,
                          color: const Color.fromARGB(255, 187, 187, 187)),
                    ),
                    // Cột 2: Chứa 2 hàng (hàng 1 có icon và text, hàng 2 có text)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.account_balance_wallet_outlined,
                                color: Colors.red,
                              ), // Icon ở hàng 1
                              SizedBox(width: 5),
                              Text('Ví ShoppePay'), // Text ở hàng 1
                            ],
                          ),
                          Text(
                            'Giảm đến 40.000Đ mua sắm mỗi ngày',
                            style: TextStyle(
                                fontSize: 10,
                                color:
                                    const Color.fromARGB(255, 175, 175, 175)),
                          ), // Text ở hàng 2
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(3.0),
                      child: VerticalDivider(
                          width: 2,
                          color: const Color.fromARGB(255, 187, 187, 187)),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.monetization_on,
                                color: Colors.yellow,
                              ), // Icon ở hàng 1
                              SizedBox(width: 5),
                              Text('Điểm danh'), // Text ở hàng 1
                            ],
                          ),
                          Text(
                            'Để nhận xu',
                            style: TextStyle(
                                fontSize: 10,
                                color:
                                    const Color.fromARGB(255, 175, 175, 175)),
                          ), // Text ở hàng 2
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(3.0),
                      child: VerticalDivider(
                          width: 2,
                          color: const Color.fromARGB(255, 187, 187, 187)),
                    ),
                    // Cột 4: Chứa icon
                    Icon(
                      Icons.monetization_on,
                      color: Colors.red,
                    ),
                  ],
                ),
              )),
          // Phần dưới: Danh sách sản phẩm
          Expanded(
            child: Container(
              padding: EdgeInsets.only(left: 10, right: 10, bottom: 10),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: List.generate(20, (index) {
                  return Card(
                    elevation: 5,
                    child: Center(
                      child: Text(
                          "Sản phẩm $index"), // Thay bằng dữ liệu sản phẩm thực tế
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(color: Colors.grey, child: MyBottom()),
    );
  }

  Widget MyPageView() {
    return PageView(
      onPageChanged: (value) {
        setState(() {
          currentPage = value;
        });
      },
      children: List.generate(10, (index) => MyPageViewItem(index)),
    );
  }

  Widget Indicator(int length, int currentPage) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
          length,
          (index) => Container(
                width: 10,
                height: 10,
                margin: EdgeInsets.symmetric(horizontal: 1),
                decoration: BoxDecoration(
                    color: currentPage == index ? Colors.blue : Colors.grey,
                    shape: BoxShape.circle),
              )),
    );
  }

  Widget MyPageViewItem(int index) {
    return Container(
      child: Image.network(
        'https://images2.thanhnien.vn/528068263637045248/2024/1/25/e093e9cfc9027d6a142358d24d2ee350-65a11ac2af785880-17061562929701875684912.jpg', // Địa chỉ URL của ảnh
        fit: BoxFit.cover,
      ),
    );
  }

  Widget MyBottom() {
    return BottomNavigationBar(
      currentIndex: selectIndex,
      backgroundColor: Colors.white, // Màu nền của BottomNavigationBar
      selectedItemColor:
          const Color.fromARGB(255, 246, 162, 162), // Màu cho mục được chọn
      unselectedItemColor: Colors.grey, // Màu cho mục ko chọn
      type: BottomNavigationBarType
          .fixed, // Loại thanh điều hướng cố định nếu có nhiều mục
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border),
          label: "Gợi ý",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shop),
          label: "Mall",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.photo_camera_front),
          label: "Live",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.video_collection),
          label: "Video",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications),
          label: "Thông báo",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: "Tôi",
        ),
      ],
      onTap: (int index) {
        setState(() {
          selectIndex = index;
        });
      },
    );
  }
}
