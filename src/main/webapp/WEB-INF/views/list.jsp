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
    <title>管理员后台 · 校园马拉松报名系统</title>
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
            margin-left: 1rem;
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
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 1rem;
        }
        .card-stats {
            background: #fff;
            border: none;
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.06);
            transition: transform 0.2s ease;
        }
        .card-stats:hover {
            transform: translateY(-2px);
        }
        .card-stats .card-body {
            padding: 1.25rem 1.5rem;
        }
        .stat-number {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary-blue);
        }
        .stat-label {
            font-size: 0.9rem;
            color: #6c757d;
            margin-bottom: 0;
        }
        .stat-icon {
            font-size: 2.2rem;
            color: var(--primary-green);
            opacity: 0.7;
        }
        .table-card {
            background: #fff;
            border: none;
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.06);
            overflow: hidden;
            margin-top: 1.5rem;
        }
        .table-card .card-header {
            background: transparent;
            border-bottom: 1px solid #e9ecef;
            padding: 1.25rem 1.5rem;
        }
        .table-card .card-header h5 {
            margin: 0;
            font-weight: 600;
            color: #212529;
        }
        .table-campus {
            margin-bottom: 0;
        }
        .table-campus thead th {
            background: #f8f9fa;
            color: #495057;
            font-weight: 600;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.3px;
            border-bottom: 2px solid #dee2e6;
            padding: 1rem 1rem;
            white-space: nowrap;
        }
        .table-campus tbody td {
            padding: 0.85rem 1rem;
            vertical-align: middle;
            font-size: 0.95rem;
            border-bottom: 1px solid #f0f0f0;
        }
        .table-campus tbody tr:hover {
            background: #f0f7ff;
        }
        .table-campus tbody tr:last-child td {
            border-bottom: none;
        }
        .table-campus .btn-action {
            padding: 0.3rem 0.6rem;
            font-size: 0.8rem;
            border-radius: 8px;
            transition: all 0.2s;
            margin-right: 4px;
        }
        .table-campus .btn-action i {
            margin-right: 3px;
        }
        .btn-status-approve {
            padding: 0.25rem 0.65rem;
            font-size: 0.75rem;
            border-radius: 8px;
            font-weight: 600;
        }
        .btn-status-reject {
            padding: 0.25rem 0.65rem;
            font-size: 0.75rem;
            border-radius: 8px;
            font-weight: 600;
        }
        .badge-status {
            font-size: 0.8rem;
            font-weight: 500;
            padding: 0.35em 0.75em;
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
        .empty-state {
            padding: 3rem 1rem;
            text-align: center;
            color: #adb5bd;
        }
        .empty-state i {
            font-size: 3rem;
            margin-bottom: 1rem;
        }
        .empty-state p {
            font-size: 1.1rem;
        }
        .alert-floating {
            position: fixed;
            top: 80px;
            right: 20px;
            z-index: 9999;
            min-width: 300px;
            border-radius: 12px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.12);
            animation: slideIn 0.3s ease;
        }
        @keyframes slideIn {
            from { transform: translateX(100%); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }
        .footer-campus {
            text-align: center;
            padding: 1.5rem 0;
            color: #6c757d;
            font-size: 0.85rem;
        }
        /* 状态快速操作行内表单 */
        .status-form {
            display: inline;
        }
        .status-form button {
            border: none;
            background: none;
            padding: 0;
        }
        @media (max-width: 768px) {
            .table-campus thead th,
            .table-campus tbody td {
                padding: 0.75rem 0.5rem;
                font-size: 0.85rem;
            }
            .table-campus .btn-action {
                padding: 0.2rem 0.4rem;
                font-size: 0.7rem;
            }
            .stat-number {
                font-size: 1.5rem;
            }
            .navbar-campus .navbar-brand {
                font-size: 1.1rem;
            }
            .admin-badge-header {
                font-size: 0.7rem;
                padding: 0.2rem 0.6rem;
                margin-left: 0.5rem;
            }
        }
    </style>
</head>
<body>

<!-- 顶部导航栏（管理员风格） -->
<nav class="navbar navbar-campus">
    <div class="container">
        <div class="d-flex align-items-center">
            <span class="navbar-brand">
                <i class="fas fa-running"></i> 校园马拉松报名系统
            </span>
            <span class="admin-badge-header">
                <i class="fas fa-shield-alt"></i> 管理员后台
            </span>
        </div>
        <div class="d-flex align-items-center gap-2">
            <a href="${pageContext.request.contextPath}/" class="admin-nav-link" title="返回首页">
                <i class="fas fa-home me-1"></i><span class="d-none d-sm-inline">首页</span>
            </a>
            <a href="${pageContext.request.contextPath}/admin/logout" class="admin-nav-link" title="退出登录" style="color:rgba(255,255,255,0.5);">
                <i class="fas fa-sign-out-alt me-1"></i><span class="d-none d-sm-inline">退出</span>
            </a>
            <a href="${pageContext.request.contextPath}/registration/add" class="btn btn-success btn-sm" style="border-radius:10px;">
                <i class="fas fa-plus me-1"></i> 新增报名
            </a>
        </div>
    </div>
</nav>

<!-- 消息提示 -->
<c:if test="${not empty message}">
    <div class="alert alert-success alert-dismissible fade show alert-floating" role="alert">
        <i class="fas fa-check-circle me-2"></i> ${message}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<div class="main-container">
    <!-- 统计卡片（4 张） -->
    <div class="row g-3 mb-4">
        <div class="col-md-3 col-6">
            <div class="card card-stats">
                <div class="card-body d-flex align-items-center justify-content-between">
                    <div>
                        <p class="stat-label"><i class="fas fa-users me-1"></i> 总报名数</p>
                        <span class="stat-number">${runners.size()}</span>
                    </div>
                    <i class="fas fa-clipboard-list stat-icon"></i>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="card card-stats">
                <div class="card-body d-flex align-items-center justify-content-between">
                    <div>
                        <p class="stat-label"><i class="fas fa-check-circle me-1"></i> 已通过</p>
                        <span class="stat-number" style="color:#198754;">
                            <c:set var="approvedCount" value="0"/>
                            <c:forEach var="r" items="${runners}">
                                <c:if test="${r.status == 'APPROVED'}">
                                    <c:set var="approvedCount" value="${approvedCount + 1}"/>
                                </c:if>
                            </c:forEach>
                            ${approvedCount}
                        </span>
                    </div>
                    <i class="fas fa-flag-checkered stat-icon" style="color:#198754;"></i>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="card card-stats">
                <div class="card-body d-flex align-items-center justify-content-between">
                    <div>
                        <p class="stat-label"><i class="fas fa-hourglass-half me-1"></i> 待审核</p>
                        <span class="stat-number" style="color:#ffc107;">
                            <c:set var="pendingCount" value="0"/>
                            <c:forEach var="r" items="${runners}">
                                <c:if test="${r.status == 'PENDING'}">
                                    <c:set var="pendingCount" value="${pendingCount + 1}"/>
                                </c:if>
                            </c:forEach>
                            ${pendingCount}
                        </span>
                    </div>
                    <i class="fas fa-clock stat-icon" style="color:#ffc107;"></i>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="card card-stats">
                <div class="card-body d-flex align-items-center justify-content-between">
                    <div>
                        <p class="stat-label"><i class="fas fa-times-circle me-1"></i> 已拒绝</p>
                        <span class="stat-number" style="color:#dc3545;">
                            <c:set var="rejectedCount" value="0"/>
                            <c:forEach var="r" items="${runners}">
                                <c:if test="${r.status == 'REJECTED'}">
                                    <c:set var="rejectedCount" value="${rejectedCount + 1}"/>
                                </c:if>
                            </c:forEach>
                            ${rejectedCount}
                        </span>
                    </div>
                    <i class="fas fa-ban stat-icon" style="color:#dc3545;"></i>
                </div>
            </div>
        </div>
    </div>

    <!-- 报名列表卡片 -->
    <div class="table-card">
        <div class="card-header d-flex flex-wrap align-items-center justify-content-between gap-2">
            <h5><i class="fas fa-list me-2 text-primary"></i>报名列表
                <span class="badge bg-secondary ms-2" style="border-radius:20px;">${runners.size()} 条</span>
            </h5>
            <div class="d-flex gap-2">
                <a href="${pageContext.request.contextPath}/registration/add" class="btn btn-success btn-sm" style="border-radius:10px;">
                    <i class="fas fa-plus me-1"></i> 新增报名
                </a>
            </div>
        </div>
        <div class="table-responsive">
            <table class="table table-campus">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>姓名</th>
                        <th>学号</th>
                        <th>电话</th>
                        <th>参赛项目</th>
                        <th>状态</th>
                        <th class="text-center">审核操作</th>
                        <th class="text-center">管理操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="r" items="${runners}" varStatus="vs">
                    <tr>
                        <td class="text-muted fw-bold">${vs.count}</td>
                        <td><i class="fas fa-user-graduate me-1 text-primary"></i>${r.name}</td>
                        <td><span class="font-monospace">${r.studentId}</span></td>
                        <td>${r.phone}</td>
                        <td>
                            <c:choose>
                                <c:when test="${r.eventCategory == '5km'}"><i class="fas fa-walking me-1 text-success"></i>5公里迷你马拉松</c:when>
                                <c:when test="${r.eventCategory == '10km'}"><i class="fas fa-person-running me-1 text-info"></i>10公里健康跑</c:when>
                                <c:when test="${r.eventCategory == 'half'}"><i class="fas fa-running me-1 text-warning"></i>半程马拉松</c:when>
                                <c:when test="${r.eventCategory == 'full'}"><i class="fas fa-person-running me-1 text-danger"></i>全程马拉松</c:when>
                                <c:otherwise>${r.eventCategory}</c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <span class="badge badge-status badge-${r.status.toLowerCase()}">
                                <c:choose>
                                    <c:when test="${r.status == 'PENDING'}"><i class="fas fa-clock me-1"></i>待审核</c:when>
                                    <c:when test="${r.status == 'APPROVED'}"><i class="fas fa-check me-1"></i>已通过</c:when>
                                    <c:when test="${r.status == 'REJECTED'}"><i class="fas fa-times me-1"></i>已拒绝</c:when>
                                    <c:otherwise>${r.status}</c:otherwise>
                                </c:choose>
                            </span>
                        </td>
                        <td class="text-center">
                            <c:choose>
                                <c:when test="${r.status == 'PENDING'}">
                                    <form method="post" action="${pageContext.request.contextPath}/registration/update" class="status-form" style="display:inline-flex;gap:4px;">
                                        <input type="hidden" name="id" value="${r.id}">
                                        <input type="hidden" name="name" value="${r.name}">
                                        <input type="hidden" name="studentId" value="${r.studentId}">
                                        <input type="hidden" name="phone" value="${r.phone}">
                                        <input type="hidden" name="eventCategory" value="${r.eventCategory}">
                                        <input type="hidden" name="status" value="APPROVED">
                                        <button type="submit" class="btn btn-success btn-status-approve" title="审核通过" onclick="return confirm('确认通过「${r.name}」的报名申请？')">
                                            <i class="fas fa-check"></i> 通过
                                        </button>
                                    </form>
                                    <form method="post" action="${pageContext.request.contextPath}/registration/update" class="status-form">
                                        <input type="hidden" name="id" value="${r.id}">
                                        <input type="hidden" name="name" value="${r.name}">
                                        <input type="hidden" name="studentId" value="${r.studentId}">
                                        <input type="hidden" name="phone" value="${r.phone}">
                                        <input type="hidden" name="eventCategory" value="${r.eventCategory}">
                                        <input type="hidden" name="status" value="REJECTED">
                                        <button type="submit" class="btn btn-outline-danger btn-status-reject" title="拒绝" onclick="return confirm('确认拒绝「${r.name}」的报名申请？')">
                                            <i class="fas fa-times"></i> 拒绝
                                        </button>
                                    </form>
                                </c:when>
                                <c:when test="${r.status == 'APPROVED'}">
                                    <form method="post" action="${pageContext.request.contextPath}/registration/update" class="status-form">
                                        <input type="hidden" name="id" value="${r.id}">
                                        <input type="hidden" name="name" value="${r.name}">
                                        <input type="hidden" name="studentId" value="${r.studentId}">
                                        <input type="hidden" name="phone" value="${r.phone}">
                                        <input type="hidden" name="eventCategory" value="${r.eventCategory}">
                                        <input type="hidden" name="status" value="PENDING">
                                        <button type="submit" class="btn btn-warning btn-sm" style="border-radius:8px;font-size:0.75rem;font-weight:600;" title="撤销审核" onclick="return confirm('将「${r.name}」的状态改为待审核？')">
                                            <i class="fas fa-undo"></i> 撤销
                                        </button>
                                    </form>
                                </c:when>
                                <c:when test="${r.status == 'REJECTED'}">
                                    <form method="post" action="${pageContext.request.contextPath}/registration/update" class="status-form">
                                        <input type="hidden" name="id" value="${r.id}">
                                        <input type="hidden" name="name" value="${r.name}">
                                        <input type="hidden" name="studentId" value="${r.studentId}">
                                        <input type="hidden" name="phone" value="${r.phone}">
                                        <input type="hidden" name="eventCategory" value="${r.eventCategory}">
                                        <input type="hidden" name="status" value="PENDING">
                                        <button type="submit" class="btn btn-outline-secondary btn-sm" style="border-radius:8px;font-size:0.75rem;font-weight:600;" title="重新审核" onclick="return confirm('将「${r.name}」重新设为待审核？')">
                                            <i class="fas fa-redo"></i> 重审
                                        </button>
                                    </form>
                                </c:when>
                            </c:choose>
                        </td>
                        <td class="text-center">
                            <a href="${pageContext.request.contextPath}/registration/detail/${r.id}" class="btn btn-outline-info btn-action" title="查看详情">
                                <i class="fas fa-eye"></i> <span class="d-none d-md-inline">详情</span>
                            </a>
                            <a href="${pageContext.request.contextPath}/registration/edit/${r.id}" class="btn btn-outline-primary btn-action" title="编辑">
                                <i class="fas fa-edit"></i> <span class="d-none d-md-inline">编辑</span>
                            </a>
                            <a href="${pageContext.request.contextPath}/registration/delete/${r.id}" class="btn btn-outline-danger btn-action" title="删除" onclick="return confirm('确定要删除「${r.name}」的报名记录吗？此操作不可撤销。')">
                                <i class="fas fa-trash-alt"></i> <span class="d-none d-md-inline">删除</span>
                            </a>
                        </td>
                    </tr>
                    </c:forEach>
                    <c:if test="${empty runners}">
                    <tr>
                        <td colspan="8">
                            <div class="empty-state">
                                <i class="fas fa-inbox"></i>
                                <p class="mb-1">暂无报名记录</p>
                                <small class="text-muted">点击上方「新增报名」按钮添加第一条记录</small>
                            </div>
                        </td>
                    </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- 页脚 -->
<div class="footer-campus">
    <div class="container">
        <p class="mb-0">
            <i class="fas fa-running me-1"></i> 校园马拉松报名系统 &nbsp;·&nbsp;
            <i class="fas fa-shield-alt me-1" style="color:#37474f;"></i> 管理员后台 &nbsp;·&nbsp;
            <i class="fas fa-heart text-danger me-1"></i> 青春飞扬，奔跑不息
        </p>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // 自动隐藏消息提示
    setTimeout(function() {
        var alerts = document.querySelectorAll('.alert-floating');
        alerts.forEach(function(alert) {
            var bsAlert = new bootstrap.Alert(alert);
            bsAlert.close();
        });
    }, 4000);
</script>
</body>
</html>
