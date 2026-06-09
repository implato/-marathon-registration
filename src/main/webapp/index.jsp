<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>校园马拉松报名系统</title>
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
            background: linear-gradient(135deg, #e8f5e9 0%, #f1f8e9 30%, #fff8e1 70%, #fce4ec 100%);
            padding: 1.5rem;
        }
        .entry-wrapper {
            width: 100%;
            max-width: 680px;
            text-align: center;
        }
        /* 顶部 logo 区 */
        .hero-section {
            margin-bottom: 2.5rem;
        }
        .hero-icon {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 96px;
            height: 96px;
            border-radius: 50%;
            background: linear-gradient(135deg, #2e7d32, #1b5e20);
            color: #fff;
            font-size: 2.8rem;
            box-shadow: 0 12px 36px rgba(46,125,50,0.25);
            margin-bottom: 1.25rem;
            animation: float 3s ease-in-out infinite;
        }
        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-6px); }
        }
        .hero-section h1 {
            font-size: 2.4rem;
            font-weight: 800;
            color: #1b5e20;
            letter-spacing: 1px;
            margin-bottom: 0.5rem;
        }
        .hero-section p {
            color: #6c757d;
            font-size: 1rem;
            max-width: 400px;
            margin: 0 auto;
        }
        .hero-section p i {
            color: #f9a825;
        }
        /* 入口卡片 */
        .entry-cards {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.25rem;
            margin-bottom: 2rem;
        }
        @media (max-width: 520px) {
            .entry-cards {
                grid-template-columns: 1fr;
                gap: 1rem;
            }
            .hero-section h1 { font-size: 1.8rem; }
        }
        .entry-card {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 2.5rem 1.5rem;
            background: #fff;
            border: 2px solid transparent;
            border-radius: 24px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.06);
            text-decoration: none;
            transition: all 0.3s ease;
            cursor: pointer;
            position: relative;
            overflow: hidden;
        }
        .entry-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            border-radius: 24px 24px 0 0;
            transition: height 0.3s ease;
        }
        .entry-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 16px 48px rgba(0,0,0,0.1);
        }
        .entry-card:hover::before {
            height: 6px;
        }
        /* 参赛者入口 */
        .entry-card-runner {
            border-color: #c8e6c9;
        }
        .entry-card-runner::before {
            background: linear-gradient(90deg, #2e7d32, #66bb6a);
        }
        .entry-card-runner:hover {
            border-color: #2e7d32;
        }
        .entry-card-runner .card-icon {
            color: #2e7d32;
        }
        .entry-card-runner .btn-entry {
            background: linear-gradient(135deg, #2e7d32, #1b5e20);
            color: #fff;
        }
        .entry-card-runner .btn-entry:hover {
            box-shadow: 0 6px 20px rgba(46,125,50,0.3);
        }
        /* 管理员入口 */
        .entry-card-admin {
            border-color: #bbdefb;
        }
        .entry-card-admin::before {
            background: linear-gradient(90deg, #1565c0, #42a5f5);
        }
        .entry-card-admin:hover {
            border-color: #1565c0;
        }
        .entry-card-admin .card-icon {
            color: #1565c0;
        }
        .entry-card-admin .btn-entry {
            background: linear-gradient(135deg, #1565c0, #0d47a1);
            color: #fff;
        }
        .entry-card-admin .btn-entry:hover {
            box-shadow: 0 6px 20px rgba(21,101,192,0.3);
        }
        .entry-card .card-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
            transition: transform 0.3s ease;
        }
        .entry-card:hover .card-icon {
            transform: scale(1.1);
        }
        .entry-card h3 {
            font-size: 1.3rem;
            font-weight: 700;
            color: #212529;
            margin-bottom: 0.4rem;
        }
        .entry-card .card-desc {
            font-size: 0.85rem;
            color: #6c757d;
            margin-bottom: 1.25rem;
            line-height: 1.5;
        }
        .entry-card .btn-entry {
            border: none;
            border-radius: 14px;
            padding: 0.65rem 2rem;
            font-weight: 600;
            font-size: 0.95rem;
            transition: all 0.25s ease;
            text-decoration: none;
            display: inline-block;
        }
        .entry-card .btn-entry:hover {
            color: #fff;
            transform: translateY(-1px);
        }
        .entry-card .btn-entry i {
            margin-right: 6px;
        }
        /* 底部装饰 */
        .footer-deco {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.75rem;
            color: #adb5bd;
            font-size: 0.85rem;
        }
        .footer-deco .line {
            flex: 1;
            max-width: 80px;
            height: 1px;
            background: #dee2e6;
        }
        .footer-deco i {
            color: #e53935;
        }
    </style>
</head>
<body>

<div class="entry-wrapper">
    <!-- 顶部 logo 区 -->
    <div class="hero-section">
        <div class="hero-icon">
            <i class="fas fa-running"></i>
        </div>
        <h1>校园马拉松</h1>
        <p><i class="fas fa-location-dot me-1"></i> 青春赛道 · 活力校园 · 奔跑无止境</p>
    </div>

    <!-- 入口卡片 -->
    <div class="entry-cards">
        <!-- 参赛者报名 -->
        <a href="${pageContext.request.contextPath}/register" class="entry-card entry-card-runner">
            <div class="card-icon">
                <i class="fas fa-user-graduate"></i>
            </div>
            <h3>我要报名</h3>
            <p class="card-desc">在线填写报名信息<br>选择参赛项目，轻松完成报名</p>
            <span class="btn-entry">
                <i class="fas fa-arrow-right"></i> 立即报名
            </span>
        </a>

        <!-- 管理员后台 -->
        <a href="${pageContext.request.contextPath}/admin/login" class="entry-card entry-card-admin">
            <div class="card-icon">
                <i class="fas fa-shield-alt"></i>
            </div>
            <h3>管理员入口</h3>
            <p class="card-desc">管理报名记录<br>审核状态、编辑信息、数据统计</p>
            <span class="btn-entry">
                <i class="fas fa-arrow-right"></i> 进入后台
            </span>
        </a>
    </div>

    <!-- 底部装饰 -->
    <div class="footer-deco">
        <span class="line"></span>
        <span><i class="fas fa-heart"></i> 青春飞扬，奔跑不息 <i class="fas fa-heart"></i></span>
        <span class="line"></span>
    </div>
</div>

</body>
</html>
