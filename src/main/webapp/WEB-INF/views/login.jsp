<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>管理员登录 · 校园马拉松报名系统</title>
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome 6 CDN -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: "Segoe UI", "PingFang SC", "Microsoft YaHei", sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #263238 0%, #37474f 50%, #455a64 100%);
            padding: 1.5rem;
        }
        .login-wrapper {
            width: 100%;
            max-width: 420px;
        }
        /* 顶部 logo */
        .login-header {
            text-align: center;
            margin-bottom: 2rem;
        }
        .login-header .icon-circle {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: linear-gradient(135deg, #2e7d32, #1b5e20);
            color: #fff;
            font-size: 2.2rem;
            box-shadow: 0 8px 24px rgba(46,125,50,0.3);
            margin-bottom: 1rem;
        }
        .login-header h1 {
            font-size: 1.5rem;
            font-weight: 700;
            color: #fff;
            letter-spacing: 1px;
        }
        .login-header p {
            color: rgba(255,255,255,0.6);
            font-size: 0.85rem;
            margin-top: 0.25rem;
        }
        /* 登录卡片 */
        .login-card {
            background: #fff;
            border: none;
            border-radius: 20px;
            box-shadow: 0 16px 48px rgba(0,0,0,0.25);
            padding: 2.25rem 2rem;
        }
        .login-card .card-title {
            font-size: 1.1rem;
            font-weight: 700;
            color: #37474f;
            text-align: center;
            margin-bottom: 1.5rem;
        }
        .login-card .card-title i {
            color: #37474f;
            margin-right: 8px;
        }
        .form-label {
            font-weight: 600;
            color: #495057;
            font-size: 0.85rem;
            margin-bottom: 0.35rem;
        }
        .input-group-custom {
            position: relative;
        }
        .input-group-custom .form-control {
            border-radius: 12px;
            border: 1.5px solid #e0e0e0;
            padding: 0.7rem 1rem 0.7rem 2.6rem;
            font-size: 0.95rem;
            transition: all 0.2s;
            background: #fafafa;
        }
        .input-group-custom .form-control:focus {
            border-color: #37474f;
            box-shadow: 0 0 0 3px rgba(55,71,79,0.12);
            background: #fff;
        }
        .input-group-custom .input-icon {
            position: absolute;
            left: 0.9rem;
            top: 50%;
            transform: translateY(-50%);
            color: #adb5bd;
            font-size: 1rem;
            z-index: 5;
            pointer-events: none;
        }
        .input-group-custom:focus-within .input-icon {
            color: #37474f;
        }
        .btn-login {
            width: 100%;
            background: linear-gradient(135deg, #37474f 0%, #263238 100%);
            border: none;
            border-radius: 12px;
            padding: 0.75rem;
            font-weight: 700;
            font-size: 1rem;
            color: #fff;
            transition: all 0.25s ease;
            letter-spacing: 0.5px;
        }
        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 24px rgba(55,71,79,0.35);
            color: #fff;
        }
        .btn-login:active {
            transform: translateY(0);
        }
        .error-alert {
            background: #fff5f5;
            border: 1px solid #fecaca;
            border-radius: 12px;
            padding: 0.75rem 1rem;
            color: #b91c1c;
            font-size: 0.9rem;
            margin-bottom: 1.25rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .error-alert i {
            font-size: 1rem;
        }
        .login-footer {
            text-align: center;
            margin-top: 1.5rem;
        }
        .login-footer a {
            color: rgba(255,255,255,0.6);
            text-decoration: none;
            font-size: 0.85rem;
            transition: color 0.2s;
        }
        .login-footer a:hover {
            color: #fff;
        }
        .login-footer a i {
            margin-right: 5px;
        }
        @media (max-width: 480px) {
            .login-card {
                padding: 1.5rem 1.25rem;
            }
            .login-header h1 {
                font-size: 1.25rem;
            }
        }
    </style>
</head>
<body>

<div class="login-wrapper">
    <!-- 顶部 logo 区 -->
    <div class="login-header">
        <div class="icon-circle">
            <i class="fas fa-shield-alt"></i>
        </div>
        <h1>管理员登录</h1>
        <p><i class="fas fa-lock me-1"></i>校园马拉松报名系统后台管理</p>
    </div>

    <!-- 登录卡片 -->
    <div class="login-card">
        <div class="card-title">
            <i class="fas fa-key"></i> 请输入管理员凭据
        </div>

        <!-- 错误提示 -->
        <c:if test="${not empty error}">
            <div class="error-alert">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/admin/login" method="post" autocomplete="off">
            <!-- 用户名 -->
            <div class="mb-3">
                <label class="form-label" for="username">
                    <i class="fas fa-user me-1"></i>用户名
                </label>
                <div class="input-group-custom">
                    <i class="fas fa-user input-icon"></i>
                    <input type="text" id="username" name="username" class="form-control"
                           placeholder="请输入管理员用户名" required autofocus>
                </div>
            </div>

            <!-- 密码 -->
            <div class="mb-4">
                <label class="form-label" for="password">
                    <i class="fas fa-lock me-1"></i>密码
                </label>
                <div class="input-group-custom">
                    <i class="fas fa-lock input-icon"></i>
                    <input type="password" id="password" name="password" class="form-control"
                           placeholder="请输入管理员密码" required>
                </div>
            </div>

            <!-- 登录按钮 -->
            <button type="submit" class="btn btn-login">
                <i class="fas fa-sign-in-alt me-2"></i>登 录
            </button>
        </form>
    </div>

    <!-- 底部链接 -->
    <div class="login-footer">
        <a href="${pageContext.request.contextPath}/">
            <i class="fas fa-arrow-left"></i> 返回首页
        </a>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
