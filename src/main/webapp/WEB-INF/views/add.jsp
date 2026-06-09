<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    // 管理员登录鉴权
    Boolean adminLoggedIn = (Boolean) session.getAttribute("adminLoggedIn");
    if (adminLoggedIn == null || !adminLoggedIn) {
        response.sendRedirect(request.getContextPath() + "/admin/login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>新增报名 - 校园马拉松</title>
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome 6 CDN -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-blue: #1a73e8;
            --primary-green: #1b9b3b;
            --light-bg: #f0f4f8;
            --admin-accent: #37474f;
        }
        body {
            background: var(--light-bg);
            font-family: "Segoe UI", "PingFang SC", "Microsoft YaHei", sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .navbar-campus {
            background: linear-gradient(135deg, #263238 0%, var(--admin-accent) 100%);
            box-shadow: 0 2px 12px rgba(0,0,0,0.15);
            padding: 0.75rem 0;
        }
        .navbar-campus .navbar-brand {
            color: #fff;
            font-weight: 700;
            font-size: 1.4rem;
            letter-spacing: 0.5px;
        }
        .navbar-campus .navbar-brand i {
            margin-right: 8px;
        }
        .admin-badge-header {
            display: inline-flex;
            align-items: center;
            background: rgba(255,255,255,0.15);
            color: #fff;
            border-radius: 20px;
            padding: 0.3rem 0.9rem;
            font-size: 0.8rem;
            font-weight: 600;
            letter-spacing: 0.3px;
            margin-left: 0.75rem;
        }
        .admin-badge-header i {
            margin-right: 5px;
        }
        .admin-nav-link {
            color: rgba(255,255,255,0.7);
            text-decoration: none;
            font-size: 0.85rem;
            padding: 0.3rem 0.75rem;
            border-radius: 8px;
            transition: all 0.2s;
        }
        .admin-nav-link:hover {
            color: #fff;
            background: rgba(255,255,255,0.1);
        }
        .main-container {
            max-width: 680px;
            margin: 2rem auto;
            padding: 0 1rem;
            flex: 1;
        }
        .form-card {
            background: #fff;
            border: none;
            border-radius: 20px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.08);
            overflow: hidden;
        }
        .form-card .card-head {
            background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
            padding: 1.5rem 2rem;
            border-bottom: 1px solid #a5d6a7;
        }
        .form-card .card-head h4 {
            margin: 0;
            font-weight: 700;
            color: #1b5e20;
        }
        .form-card .card-head p {
            margin: 0.25rem 0 0;
            color: #2e7d32;
            font-size: 0.9rem;
        }
        .form-card .card-body {
            padding: 2rem;
        }
        .form-label {
            font-weight: 600;
            color: #37474f;
            font-size: 0.9rem;
            margin-bottom: 0.4rem;
        }
        .form-control, .form-select {
            border-radius: 12px;
            border: 1.5px solid #e0e0e0;
            padding: 0.65rem 1rem;
            font-size: 0.95rem;
            transition: all 0.2s;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--primary-green);
            box-shadow: 0 0 0 3px rgba(27, 155, 59, 0.15);
        }
        .form-control.is-invalid {
            border-color: #dc3545;
        }
        .form-text {
            font-size: 0.8rem;
            color: #6c757d;
        }
        .btn-submit {
            background: linear-gradient(135deg, var(--primary-green) 0%, #2e7d32 100%);
            border: none;
            border-radius: 12px;
            padding: 0.7rem 2rem;
            font-weight: 600;
            font-size: 1rem;
            color: #fff;
            transition: all 0.2s;
        }
        .btn-submit:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(27, 155, 59, 0.35);
            color: #fff;
        }
        .btn-submit:active {
            transform: translateY(0);
        }
        .btn-back {
            border-radius: 12px;
            padding: 0.7rem 1.5rem;
            font-weight: 500;
            border: 1.5px solid #dee2e6;
            color: #495057;
            background: #fff;
            transition: all 0.2s;
        }
        .btn-back:hover {
            background: #f8f9fa;
            border-color: #adb5bd;
        }
        .error-msg {
            background: #fff5f5;
            border: 1px solid #fecaca;
            border-radius: 12px;
            padding: 0.75rem 1rem;
            color: #b91c1c;
            font-size: 0.9rem;
            margin-bottom: 1.5rem;
        }
        .error-msg i {
            margin-right: 6px;
        }
        .input-icon-wrapper {
            position: relative;
        }
        .input-icon-wrapper .form-control {
            padding-left: 2.5rem;
        }
        .input-icon-wrapper .input-icon {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: #adb5bd;
        }
        .footer-campus {
            text-align: center;
            padding: 1.5rem 0;
            color: #6c757d;
            font-size: 0.85rem;
        }
        @media (max-width: 576px) {
            .form-card .card-body {
                padding: 1.25rem;
            }
            .form-card .card-head {
                padding: 1.25rem;
            }
            .navbar-campus .navbar-brand {
                font-size: 1.1rem;
            }
        }
    </style>
</head>
<body>

<!-- 顶部导航栏 -->
<nav class="navbar navbar-campus">
    <div class="container">
        <div class="d-flex align-items-center">
            <a href="${pageContext.request.contextPath}/registration/" class="navbar-brand text-decoration-none">
                <i class="fas fa-running"></i> 校园马拉松报名系统
            </a>
            <span class="admin-badge-header">
                <i class="fas fa-shield-alt"></i> 管理员后台
            </span>
        </div>
        <a href="${pageContext.request.contextPath}/registration/" class="admin-nav-link">
            <i class="fas fa-arrow-left me-1"></i> 返回列表
        </a>
    </div>
</nav>

<div class="main-container">
    <div class="form-card">
        <div class="card-head d-flex align-items-center">
            <div class="display-6 me-3" style="color:#2e7d32;">
                <i class="fas fa-file-invoice"></i>
            </div>
            <div>
                <h4><i class="fas fa-plus-circle me-2"></i>新增报名</h4>
                <p><i class="fas fa-info-circle me-1"></i>填写以下信息完成马拉松报名</p>
            </div>
        </div>
        <div class="card-body">
            <!-- 错误提示 -->
            <c:if test="${not empty error}">
                <div class="error-msg">
                    <i class="fas fa-exclamation-triangle"></i> ${error}
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/registration/" method="post" onsubmit="return validateForm()">
                <!-- 姓名 -->
                <div class="mb-3">
                    <label class="form-label" for="name">
                        <i class="fas fa-user text-success me-1"></i>姓名 <span class="text-danger">*</span>
                    </label>
                    <div class="input-icon-wrapper">
                        <i class="fas fa-user input-icon"></i>
                        <input type="text" id="name" name="name" class="form-control" placeholder="请输入姓名" required maxlength="50">
                    </div>
                </div>

                <!-- 学号 -->
                <div class="mb-3">
                    <label class="form-label" for="studentId">
                        <i class="fas fa-id-card text-success me-1"></i>学号 <span class="text-danger">*</span>
                    </label>
                    <div class="input-icon-wrapper">
                        <i class="fas fa-id-card input-icon"></i>
                        <input type="text" id="studentId" name="studentId" class="form-control" placeholder="请输入学号（如 2024001）" required pattern="[A-Za-z0-9]+" maxlength="20">
                    </div>
                    <div class="form-text"><i class="fas fa-info-circle me-1"></i>仅支持字母和数字组合</div>
                </div>

                <!-- 手机号 -->
                <div class="mb-3">
                    <label class="form-label" for="phone">
                        <i class="fas fa-phone-alt text-success me-1"></i>手机号 <span class="text-danger">*</span>
                    </label>
                    <div class="input-icon-wrapper">
                        <i class="fas fa-phone-alt input-icon"></i>
                        <input type="text" id="phone" name="phone" class="form-control" placeholder="请输入11位手机号" required pattern="1[3-9]\d{9}" maxlength="11" inputmode="numeric">
                    </div>
                    <div class="form-text"><i class="fas fa-info-circle me-1"></i>请输入11位中国大陆手机号码</div>
                </div>

                <!-- 参赛项目 -->
                <div class="mb-4">
                    <label class="form-label" for="eventCategory">
                        <i class="fas fa-flag-checkered text-success me-1"></i>参赛项目 <span class="text-danger">*</span>
                    </label>
                    <select id="eventCategory" name="eventCategory" class="form-select">
                        <option value="5km">🏃 5公里迷你马拉松</option>
                        <option value="10km">🏃‍♂️ 10公里健康跑</option>
                        <option value="half">🏅 半程马拉松（21.0975公里）</option>
                        <option value="full">🏆 全程马拉松（42.195公里）</option>
                    </select>
                </div>

                <div class="d-flex gap-3">
                    <button type="submit" class="btn btn-submit flex-fill">
                        <i class="fas fa-paper-plane me-1"></i> 提交报名
                    </button>
                    <a href="${pageContext.request.contextPath}/registration/" class="btn btn-back">
                        <i class="fas fa-arrow-left me-1"></i> 返回
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- 页脚 -->
<div class="footer-campus">
    <div class="container">
        <p class="mb-0">
            <i class="fas fa-running me-1"></i> 校园马拉松报名系统 &nbsp;·&nbsp;
            <i class="fas fa-heart text-danger me-1"></i> 青春飞扬，奔跑不息
        </p>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function validateForm() {
        var phone = document.getElementById('phone').value;
        var phoneRegex = /^1[3-9]\d{9}$/;
        if (!phoneRegex.test(phone)) {
            alert('请输入有效的11位手机号码（以1开头）');
            document.getElementById('phone').focus();
            return false;
        }
        var studentId = document.getElementById('studentId').value;
        if (studentId.trim() === '') {
            alert('请输入学号');
            document.getElementById('studentId').focus();
            return false;
        }
        var name = document.getElementById('name').value.trim();
        if (name === '') {
            alert('请输入姓名');
            document.getElementById('name').focus();
            return false;
        }
        return true;
    }
</script>
</body>
</html>
