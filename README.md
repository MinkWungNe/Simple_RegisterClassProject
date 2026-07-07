# 🎓 Dự án Quản lý Đăng ký Môn học (Servlet - JSP - MVC)

Dự án này là một ứng dụng Web Java EE hoàn chỉnh được thiết kế theo kiến trúc **MVC (Model-View-Controller)**, sử dụng **Servlets**, **JSP**, **JSTL/EL** kết hợp cơ sở dữ liệu **MySQL**. Ứng dụng tích hợp hệ thống đăng nhập bảo mật bằng cơ chế băm mật khẩu **BCrypt**.

---

## 🛠️ Công nghệ sử dụng (Tech Stack)

* **Backend:** Java 11+, Servlet 4.0.1, JDBC.
* **Security:** BCrypt (Thư viện `jbcrypt` v0.4).
* **Frontend:** JSP, JSTL 1.2, HTML5, CSS3, Bootstrap 5.
* **Database:** MySQL Server (MySQL Connector v8.0).
* **Build Tool:** Maven.
* **Server:** Apache Tomcat 9.x.

---

## 📋 Yêu cầu hệ thống (Prerequisites)

* **Java JDK** 11 trở lên.
* **Apache Tomcat** phiên bản 9.x.
* **MySQL Server** đang hoạt động.
* **Maven** đã được cấu hình biến môi trường (PATH).

---

## 🚀 Hướng dẫn cài đặt và chạy dự án (Installation & Deployment)

### Bước 1: Tải mã nguồn về máy
```bash
git clone https://github.com/your-username/quanlidangkymonhoc.git
cd quanlidangkymonhoc
```

### Bước 2: Nhập cơ sở dữ liệu (Import Database)
1. Mở hệ quản trị cơ sở dữ liệu MySQL.
2. Thực thi toàn bộ các câu lệnh SQL trong tệp tin [database.sql](database.sql) ở thư mục gốc để khởi tạo cơ sở dữ liệu `school` và các bảng cần thiết.

### Bước 3: Cấu hình kết nối MySQL
Mở tệp tin cấu hình kết nối database tại:
👉 `src/main/resources/db.properties`

Chỉnh sửa thông số kết nối phù hợp với máy của bạn:
```properties
db.url=jdbc:mysql://localhost:3306/school?useSSL=false&allowPublicKeyRetrieval=true&useUnicode=true&characterEncoding=UTF-8
db.username=root
db.password=123123
```

### Bước 4: Đóng gói và chạy dự án (Build & Deploy)
1. Sử dụng Terminal/CMD tại thư mục dự án và chạy lệnh đóng gói Maven:
   ```bash
   mvn clean package
   ```
2. Sao chép tệp tin **`quanlidangkymonhoc.war`** trong thư mục `target/` vào thư mục `webapps` của máy chủ **Tomcat**.
3. Khởi động máy chủ Tomcat và truy cập ứng dụng qua đường dẫn:
   `http://localhost:8080/quanlidangkymonhoc/`

---

## 🔑 Tài khoản đăng nhập mặc định (Default Credentials)

Khi truy cập trang quản lý, hệ thống sẽ tự động yêu cầu đăng nhập. Sử dụng tài khoản dưới đây để kiểm thử:
* **Tên đăng nhập (Username):** `admin`
* **Mật khẩu (Password):** `admin123`

---

## 📂 Cấu trúc mã nguồn theo chuẩn MVC

```text
quanlidangkymonhoc/
├── database.sql                    # Script khởi tạo Database mẫu
├── pom.xml                         # File cấu hình thư viện Maven
└── src/
    └── main/
        ├── java/
        │   └── com/
        │       └── example/
        │           ├── controller/ # Tầng điều hướng (Servlet Controllers)
        │           │   ├── LoginServlet.java
        │           │   ├── LogoutServlet.java
        │           │   ├── StudentServlet.java
        │           │   ├── UpdateStudentServlet.java
        │           │   └── DeleteStudentServlet.java
        │           ├── dao/        # Tầng truy cập dữ liệu (Data Access Objects)
        │           │   ├── StudentDAO.java
        │           │   └── UserDAO.java
        │           ├── filter/     # Tầng kiểm soát an ninh (Authentication Filter)
        │           │   └── AuthFilter.java
        │           ├── model/      # Tầng thực thể dữ liệu (Java Bean Models)
        │           │   ├── Student.java
        │           │   └── User.java
        │           └── util/       # Tầng tiện ích kết nối (Connection Manager)
        │               └── DBConnection.java
        ├── resources/
        │   └── db.properties       # File cấu hình cơ sở dữ liệu
        └── webapp/
            ├── bootstrap/          # Thư mục chứa CSS/JS Bootstrap
            ├── WEB-INF/
            │   ├── web.xml         # File cấu hình Servlet routing
            │   └── views/          # Thư mục chứa các file JSP View bảo mật
            │       ├── login.jsp
            │       ├── index.jsp
            │       └── update.jsp
            └── index.jsp           # File gốc thực hiện redirect sang Servlet
```

---

## 📋 Kịch bản Kiểm thử Hệ thống (Test Scenario)

### 🔐 1. Kiểm thử Quyền truy cập & Đăng nhập (Authentication)
* **Kịch bản 1.1: Truy cập không qua đăng nhập**
  * *Các bước:* Truy cập trực tiếp URL trang quản lý: `http://localhost:8080/quanlidangkymonhoc/student`.
  * *Kết quả kỳ vọng:* Hệ thống chặn truy cập và tự động chuyển hướng về trang `/login`.
* **Kịch bản 1.2: Đăng nhập sai thông tin**
  * *Các bước:* Nhập tài khoản/mật khẩu sai và bấm đăng nhập.
  * *Kết quả kỳ vọng:* Hệ thống báo lỗi đăng nhập không thành công trên form.
* **Kịch bản 1.3: Đăng nhập thành công**
  * *Các bước:* Nhập tài khoản mặc định (`admin` / `admin123`) và đăng nhập.
  * *Kết quả kỳ vọng:* Hệ thống đăng nhập thành công, chuyển hướng vào trang quản lý `/student`.

### 📝 2. Kiểm thử các chức năng Quản lý Đăng ký (CRUD)
* **Kịch bản 2.1: Đăng ký môn học mới (Create)**
  * *Các bước:* Điền thông tin vào form thêm mới (Tên học sinh, Môn học, Học phí) và bấm **Đăng ký**.
  * *Kết quả kỳ vọng:* Dữ liệu mới được thêm vào database và xuất hiện ở bảng danh sách, cột học phí hiển thị đúng giá trị số đã đăng ký.
* **Kịch bản 2.2: Thay đổi thông tin đăng ký (Update)**
  * *Các bước:* Bấm nút **Sửa** ở một dòng bất kỳ trên bảng, thay đổi thông tin ở trang chỉnh sửa rồi bấm **Cập nhật**.
  * *Kết quả kỳ vọng:* Hệ thống cập nhật thông tin thành công và quay lại trang danh sách với dữ liệu mới.
* **Kịch bản 2.3: Xóa thông tin đăng ký (Delete)**
  * *Các bước:* Bấm nút **Xóa** ở một dòng bất kỳ trên bảng và chọn Xác nhận (OK) trên hộp thoại.
  * *Kết quả kỳ vọng:* Bản ghi tương ứng bị xóa khỏi danh sách.

### 🚪 3. Kiểm thử Đăng xuất & Bảo mật phiên (Session Security)
* **Kịch bản 3.1: Thực hiện đăng xuất**
  * *Các bước:* Bấm nút **Đăng xuất** ở góc trên bên phải màn hình.
  * *Kết quả kỳ vọng:* Phiên làm việc bị hủy, trình duyệt chuyển hướng về trang đăng nhập `/login`.
* **Kịch bản 3.2: Bảo mật sau khi đăng xuất**
  * *Các bước:* Nhấn nút quay lại (Back) của trình duyệt sau khi đăng xuất.
  * *Kết quả kỳ vọng:* Trình duyệt không cho phép quay lại trang quản lý `/student`.

