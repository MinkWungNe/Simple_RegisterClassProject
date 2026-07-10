<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<fmt:setLocale value="vi_VN"/>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký môn học</title>
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="bootstrap/css/bootstrap.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
            height: 100vh;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            color: #2d3748;
        }
        .header-bar {
            width: 100%;
            height: 8vh;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            background: #ffffff;
            border-bottom: 1px solid #e2e8f0;
            box-shadow: 0 2px 10px rgba(0,0,0,0.02);
        }
        .header-title {
            font-size: 1.8rem;
            font-weight: 700;
            margin: 0;
            letter-spacing: 1px;
            background: linear-gradient(to right, #3182ce, #2b6cb0);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .user-info {
            position: absolute;
            right: 20px;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .welcome-text {
            font-size: 0.95rem;
            color: #4a5568;
        }
        .btn-logout {
            background: rgba(231, 76, 60, 0.1);
            border: 1px solid rgba(231, 76, 60, 0.3);
            color: #c0392b;
            padding: 6px 16px;
            border-radius: 8px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
        }
        .btn-logout:hover {
            background: #e74c3c;
            color: #fff;
            box-shadow: 0 0 10px rgba(231, 76, 60, 0.3);
            transform: translateY(-1px);
        }
        .main-container {
            width: 90%;
            height: 85vh;
            margin-top: 2.5vh;
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            display: flex;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.05);
            overflow: hidden;
        }
        .col-form {
            width: 35%;
            padding: 35px;
            border-right: 1px solid #e2e8f0;
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
        }
        .col-list {
            width: 65%;
            padding: 35px;
            display: flex;
            flex-direction: column;
            overflow: hidden;
        }
        .scrollable-table {
            flex-grow: 1;
            overflow-y: auto;
            border-radius: 8px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            padding: 5px;
        }
        .form-label {
            font-weight: 600;
            margin-bottom: 8px;
            color: #2b6cb0;
        }
        .form-control {
            background: #f8fafc;
            border: 1px solid #cbd5e0;
            color: #2d3748;
            border-radius: 8px;
            padding: 12px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
        }
        .form-control:focus {
            background: #ffffff;
            border-color: #3182ce;
            box-shadow: 0 0 0 3px rgba(49, 130, 206, 0.2);
            color: #2d3748;
        }
        .form-control::placeholder {
            color: rgba(0, 0, 0, 0.4);
        }
        .btn-submit {
            background: linear-gradient(to right, #3182ce, #4299e1);
            border: none;
            color: #fff;
            padding: 12px 25px;
            font-weight: 600;
            border-radius: 8px;
            transition: transform 0.2s, box-shadow 0.2s;
            width: 100%;
        }
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(49, 130, 206, 0.3);
        }
        .btn-reset {
            background: #edf2f7;
            border: 1px solid #cbd5e0;
            color: #4a5568;
            padding: 12px 25px;
            font-weight: 600;
            border-radius: 8px;
            transition: all 0.3s ease;
            width: 100%;
            margin-top: 10px;
        }
        .btn-reset:hover {
            background: #e2e8f0;
        }
        .table {
            color: #2d3748;
            margin-bottom: 0;
            vertical-align: middle;
        }
        .table thead th {
            border-bottom: 2px solid #cbd5e0;
            color: #4a5568;
            font-weight: 700;
            background: #edf2f7;
            text-transform: uppercase;
            font-size: 0.8rem;
            letter-spacing: 0.5px;
            position: sticky;
            top: 0;
            z-index: 10;
        }
        .table td, .table th {
            border-color: #e2e8f0;
            padding: 14px;
        }
        .table tbody tr:nth-of-type(odd) {
            background-color: #ffffff;
        }
        .table tbody tr:nth-of-type(even) {
            background-color: #f7fafc;
        }
        .table tbody tr:hover {
            background-color: #edf2f7 !important;
        }
        .action-link {
            padding: 6px 12px;
            border-radius: 6px;
            font-weight: 600;
            text-decoration: none;
            font-size: 0.85rem;
            transition: all 0.2s;
            display: inline-block;
        }
        .link-edit {
            background: rgba(49, 130, 206, 0.1);
            color: #3182ce;
            border: 1px solid rgba(49, 130, 206, 0.3);
        }
        .link-edit:hover {
            background: #3182ce;
            color: #fff;
        }
        .link-delete {
            background: rgba(229, 62, 62, 0.1);
            color: #e53e3e;
            border: 1px solid rgba(229, 62, 62, 0.3);
        }
        .link-delete:hover {
            background: #e53e3e;
            color: #fff;
        }
        /* Custom scrollbar for listing table */
        .scrollable-table::-webkit-scrollbar {
            width: 8px;
        }
        .scrollable-table::-webkit-scrollbar-track {
            background: rgba(0, 0, 0, 0.05);
        }
        .scrollable-table::-webkit-scrollbar-thumb {
            background: rgba(0, 0, 0, 0.15);
            border-radius: 4px;
        }
        .scrollable-table::-webkit-scrollbar-thumb:hover {
            background: rgba(0, 0, 0, 0.25);
        }
    </style>
</head>
<body>

    <div class="header-bar">
        <h1 class="header-title">Đăng ký môn học</h1>
        <div class="user-info">
            <span class="welcome-text">Xin chào, <strong><c:out value="${user.username}"/></strong></span>
            <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Đăng xuất</a>
        </div>
    </div>

    <div class="main-container">
        <!-- Cột trái: Form đăng ký -->
        <div class="col-form">
            <h3 style="margin-bottom: 25px; font-weight: 600; border-bottom: 2px solid #e2e8f0; padding-bottom: 10px;">Thêm Mới</h3>
            <form method="post" action="${pageContext.request.contextPath}/student">
                <div>
                    <label class="form-label" for="sname">Tên học sinh</label>
                    <input type="text" class="form-control" placeholder="Nhập tên học sinh"
                           name="sname" id="sname" required autocomplete="off">
                </div>

                <div>
                    <label class="form-label" for="course">Môn học</label>
                    <input type="text" class="form-control" placeholder="Nhập tên môn học"
                           name="course" id="course" required autocomplete="off">
                </div>

                <div>
                    <label class="form-label" for="fee">Học phí</label>
                    <input type="number" step="any" class="form-control" placeholder="Nhập học phí" 
                           name="fee" id="fee" required autocomplete="off">
                </div>

                <div style="margin-top: 15px;">
                    <button type="submit" id="submit" name="submit" class="btn-submit">Đăng ký</button>
                    <button type="reset" id="reset" class="btn-reset">Nhập lại</button>
                </div>
            </form>
        </div>

        <!-- Cột phải: Danh sách đã đăng ký -->
        <div class="col-list">
            <h3 style="margin-bottom: 25px; font-weight: 600; border-bottom: 2px solid #e2e8f0; padding-bottom: 10px;">Danh Sách Đăng Ký</h3>
            <div class="scrollable-table">
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th>Tên học sinh</th>
                            <th>Môn học</th>
                            <th>Học phí</th>
                            <th style="width: 100px; text-align: center;">Sửa</th>
                            <th style="width: 100px; text-align: center;">Xóa</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="student" items="${studentList}">
                            <tr>
                                <td><c:out value="${student.stname}"/></td>
                                <td><c:out value="${student.course}"/></td>
                                <td><fmt:formatNumber value="${student.fee}" pattern="#,##0.##"/></td>
                                <td style="text-align: center;">
                                    <a href="${pageContext.request.contextPath}/update?id=${student.id}" class="action-link link-edit">Sửa</a>
                                </td>
                                <td style="text-align: center;">
                                    <a href="${pageContext.request.contextPath}/delete?id=${student.id}" class="action-link link-delete" onclick="return confirm('Bạn có chắc chắn muốn xóa đăng ký này?');">Xóa</a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty studentList}">
                            <tr>
                                <td colspan="5" style="text-align: center; color: rgba(0,0,0,0.4); padding: 30px;">
                                    Chưa có đăng ký môn học nào.
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS Bundle -->
    <script src="bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>
