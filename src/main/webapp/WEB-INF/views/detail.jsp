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
    <title>报名详情 - 校园马拉松</title>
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
            max-width: 720px;
            margin: 2rem auto;
            padding: 0 1rem;
            flex: 1;
        }
        .detail-card {
            background: #fff;
            border: none;
            border-radius: 20px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.08);
            overflow: hidden;
        }
        .detail-card .card-head {
            background: linear-gradient(135deg, #e8eaf6 0%, #c5cae9 100%);
            padding: 1.5rem 2rem;
            border-bottom: 1px solid #9fa8da;
        }
        .detail-card .card-head h4 {
            margin: 0;
            font-weight: 700;
            color: #283593;
        }
        .detail-card .card-head p {
            margin: 0.25rem 0 0;
            color: #3949ab;
            font-size: 0.9rem;
        }
        .detail-card .card-body {
            padding: 2rem;
        }
        .detail-row {
            display: flex;
            align-items: center;
            padding: 1rem 0;
            border-bottom: 1px solid #f0f0f0;
        }
        .detail-row:last-child {
            border-bottom: none;
        }
        .detail-label {
            flex: 0 0 120px;
            font-weight: 600;
            color: #6c757d;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.3px;
        }
        .detail-value {
            flex: 1;
            font-size: 1.05rem;
            color: #212529;
        }
        .detail-value .icon-bg {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            border-radius: 12px;
            margin-right: 12px;
            font-size: 1.1rem;
        }
        .icon-bg-blue { background: #e3f2fd; color: #1565c0; }
        .icon-bg-green { background: #e8f5e9; color: #2e7d32; }
        .icon-bg-orange { background: #fff3e0; color: #e65100; }
        .icon-bg-purple { background: #f3e5f5; color: #6a1b9a; }
        .icon-bg-red { background: #ffebee; color: #c62828; }
        .icon-bg-teal { background: #e0f2f1; color: #00695c; }
        .badge-status {
            font-size: 0.95rem;
            font-weight: 500;
            padding: 0.45em 1em;
            border-radius: 20px;
        }
        .badge-pending {
            background-color: #fff3cd;
            color: #856404;
        }
        .badge-approved {
            background-color: #d1e7dd;
            color: #0a3622;
        }
        .badge-rejected {
            background-color: #f8d7da;
            color: #58151c;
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
        .btn-edit-detail {
            border-radius: 12px;
            padding: 0.7rem 1.5rem;
            font-weight: 600;
            background: linear-gradient(135deg, var(--primary-blue) 0%, #0d47a1 100%);
            border: none;
            color: #fff;
            transition: all 0.2s;
        }
        .btn-edit-detail:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(26, 115, 232, 0.35);
            color: #fff;
        }
        .id-badge {
            display: inline-block;
            background: #e3f2fd;
            color: #1565c0;
            border-radius: 8px;
            padding: 0.25rem 0.75rem;
            font-size: 0.8rem;
            font-weight: 700;
            font-family: monospace;
        }
        .footer-campus {
            text-align: center;
            padding: 1.5rem 0;
            color: #6c757d;
            font-size: 0.85rem;
        }
        @media (max-width: 576px) {
            .detail-row {
                flex-direction: column;
                align-items: flex-start;
                gap: 0.3rem;
            }
            .detail-label {
                flex: none;
                font-size: 0.8rem;
            }
            .detail-card .card-body {
                padding: 1.25rem;
            }
            .detail-card .card-head {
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
    <div class="detail-card">
        <div class="card-head d-flex align-items-center">
            <div class="display-6 me-3" style="color:#283593;">
                <i class="fas fa-file-alt"></i>
            </div>
            <div>
                <h4><i class="fas fa-info-circle me-2"></i>报名详情</h4>
                <p>
                    <i class="fas fa-hashtag me-1"></i>记录编号：
                    <span class="id-badge">${runner.id}</span>
                </p>
            </div>
        </div>
        <div class="card-body">
            <!-- 姓名 -->
            <div class="detail-row">
                <div class="detail-label">
                    <i class="fas fa-user-circle me-1"></i> 姓名
                </div>
                <div class="detail-value">
                    <span class="icon-bg icon-bg-blue"><i class="fas fa-user"></i></span>
                    <strong>${runner.name}</strong>
                </div>
            </div>

            <!-- 学号 -->
            <div class="detail-row">
                <div class="detail-label">
                    <i class="fas fa-id-card me-1"></i> 学号
                </div>
                <div class="detail-value">
                    <span class="icon-bg icon-bg-green"><i class="fas fa-id-card"></i></span>
                    <span class="font-monospace">${runner.studentId}</span>
                </div>
            </div>

            <!-- 手机号 -->
            <div class="detail-row">
                <div class="detail-label">
                    <i class="fas fa-phone me-1"></i> 手机号
                </div>
                <div class="detail-value">
                    <span class="icon-bg icon-bg-teal"><i class="fas fa-phone-alt"></i></span>
                    ${runner.phone}
                </div>
            </div>

            <!-- 参赛项目 -->
            <div class="detail-row">
                <div class="detail-label">
                    <i class="fas fa-flag-checkered me-1"></i> 参赛项目
                </div>
                <div class="detail-value">
                    <span class="icon-bg icon-bg-orange"><i class="fas fa-running"></i></span>
                    <c:choose>
                        <c:when test="${runner.eventCategory == '5km'}">🏃 5公里迷你马拉松</c:when>
                        <c:when test="${runner.eventCategory == '10km'}">🏃‍♂️ 10公里健康跑</c:when>
                        <c:when test="${runner.eventCategory == 'half'}">🏅 半程马拉松（21.0975公里）</c:when>
                        <c:when test="${runner.eventCategory == 'full'}">🏆 全程马拉松（42.195公里）</c:when>
                        <c:otherwise>${runner.eventCategory}</c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- 审核状态 -->
            <div class="detail-row">
                <div class="detail-label">
                    <i class="fas fa-clipboard-check me-1"></i> 审核状态
                </div>
                <div class="detail-value">
                    <span class="icon-bg icon-bg-purple"><i class="fas fa-check-circle"></i></span>
                    <span class="badge badge-status badge-${runner.status.toLowerCase()}">
                        <c:choose>
                            <c:when test="${runner.status == 'PENDING'}"><i class="fas fa-clock me-1"></i>待审核</c:when>
                            <c:when test="${runner.status == 'APPROVED'}"><i class="fas fa-check me-1"></i>已通过</c:when>
                            <c:when test="${runner.status == 'REJECTED'}"><i class="fas fa-times me-1"></i>已拒绝</c:when>
                            <c:otherwise>${runner.status}</c:otherwise>
                        </c:choose>
                    </span>
                </div>
            </div>

            <!-- 操作按钮 -->
            <div class="d-flex gap-3 mt-4 pt-3">
                <a href="${pageContext.request.contextPath}/registration/edit/${runner.id}" class="btn btn-edit-detail">
                    <i class="fas fa-edit me-1"></i> 编辑信息
                </a>
                <a href="${pageContext.request.contextPath}/registration/" class="btn btn-back">
                    <i class="fas fa-arrow-left me-1"></i> 返回列表
                </a>
            </div>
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
</body>
</html>
