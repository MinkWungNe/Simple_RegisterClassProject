<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chỉnh sửa form đăng ký</title>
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
            justify-content: center;
            align-items: center;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.05);
            overflow: hidden;
        }
        .form-wrapper {
            width: 100%;
            max-width: 500px;
            padding: 40px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
        }
        .form-label {
            font-weight: 600;
            margin-bottom: 8px;
            color: #2b6cb0;
        }
        .form-control {
            background: #ffffff;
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
        .btn-submit {
            background: linear-gradient(to right, #3182ce, #4299e1);
            border: none;
            color: #fff;
            padding: 12px 25px;
            font-weight: 600;
            border-radius: 8px;
            transition: transform 0.2s, box-shadow 0.2s;
            width: 48%;
        }
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(49, 130, 206, 0.3);
        }
        .btn-cancel {
            background: #edf2f7;
            border: 1px solid #cbd5e0;
            color: #4a5568;
            padding: 12px 25px;
            font-weight: 600;
            border-radius: 8px;
            transition: all 0.3s ease;
            width: 48%;
            text-align: center;
            text-decoration: none;
            display: inline-block;
        }
        .btn-cancel:hover {
            background: #e2e8f0;
            color: #4a5568;
        }
        .actions-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 15px;
        }
    </style>
</head>
<body>

    <div class="header-bar">
        <h1 class="header-title">Chỉnh sửa form đăng ký</h1>
        <div class="user-info">
            <span class="welcome-text">Xin chào, <strong><c:out value="${user.username}"/></strong></span>
            <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Đăng xuất</a>
        </div>
    </div>

    <div class="main-container">
        <div class="form-wrapper">
            <h3 style="margin-bottom: 25px; font-weight: 600; text-align: center; color: #00d2ff;">Cập Nhật Thông Tin</h3>
            <form method="post" action="${pageContext.request.contextPath}/update">
                <!-- Hidden Input for ID -->
                <input type="hidden" name="id" value="${student.id}">

                <div>
                    <label class="form-label" for="sname">Tên học sinh</label>
                    <input type="text" class="form-control" placeholder="Nhập tên học sinh"
                           name="sname" id="sname" value="${student.stname}" required autocomplete="off">
                </div>

                <div>
                    <label class="form-label" for="course">Môn học</label>
                    <input type="text" class="form-control" placeholder="Nhập tên môn học"
                           name="course" id="course" value="${student.course}" required autocomplete="off">
                </div>

                <div>
                    <label class="form-label" for="fee">Học phí</label>
                    <input type="number" step="any" class="form-control" placeholder="Nhập học phí" 
                           name="fce" id="fee" value="<fmt:formatNumber value="${student.fee}" groupingUsed="false"/>" required autocomplete="off">
                </div>

                <div class="actions-row">
                    <button type="submit" id="submit" name="submit" class="btn-submit">Cập nhật</button>
                    <a href="${pageContext.request.contextPath}/student" class="btn-cancel">Hủy</a>
                </div>
            </form>
        </div>
    </div>

    <!-- Bootstrap JS Bundle -->
    <script src="bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>
