<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>校园马拉松 · 在线报名</title>
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome 6 CDN -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --campus-green: #2e7d32;
            --campus-light-green: #e8f5e9;
            --campus-gold: #f9a825;
            --campus-bg: #f5f7fa;
        }
        * { box-sizing: border-box; }
        body {
            background: var(--campus-bg);
            font-family: "Segoe UI", "PingFang SC", "Microsoft YaHei", sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 2rem 1rem;
            margin: 0;
            background-image:
                radial-gradient(ellipse at 10% 20%, rgba(46,125,50,0.05) 0%, transparent 60%),
                radial-gradient(ellipse at 90% 80%, rgba(249,168,37,0.05) 0%, transparent 60%);
        }
        .register-wrapper {
            width: 100%;
            max-width: 520px;
        }
        /* 顶部装饰区 */
        .hero-icon {
            text-align: center;
            margin-bottom: 1.5rem;
        }
        .hero-icon .icon-circle {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--campus-green), #1b5e20);
            color: #fff;
            font-size: 2.2rem;
            box-shadow: 0 8px 24px rgba(46,125,50,0.25);
        }
        .hero-icon h1 {
            font-size: 1.6rem;
            font-weight: 800;
            color: #1b5e20;
            margin: 0.75rem 0 0.25rem;
            letter-spacing: 1px;
        }
        .hero-icon p {
            color: #6c757d;
            font-size: 0.9rem;
            margin: 0;
        }
        .hero-icon p i {
            color: var(--campus-gold);
        }
        /* 报名卡片 */
        .register-card {
            background: #fff;
            border: none;
            border-radius: 24px;
            box-shadow: 0 8px 40px rgba(0,0,0,0.06);
            padding: 2rem 2.25rem;
            transition: all 0.3s ease;
        }
        @media (max-width: 480px) {
            .register-card {
                padding: 1.5rem 1.25rem;
                border-radius: 18px;
            }
        }
        .register-card .form-label {
            font-weight: 600;
            color: #37474f;
            font-size: 0.85rem;
            margin-bottom: 0.35rem;
        }
        .register-card .form-label .required {
            color: #e53935;
        }
        .register-card .form-control,
        .register-card .form-select {
            border-radius: 14px;
            border: 1.5px solid #e8e8e8;
            padding: 0.7rem 1rem 0.7rem 2.6rem;
            font-size: 0.95rem;
            background: #fafafa;
            transition: all 0.25s ease;
        }
        .register-card .form-control:focus,
        .register-card .form-select:focus {
            border-color: var(--campus-green);
            background: #fff;
            box-shadow: 0 0 0 4px rgba(46,125,50,0.1);
        }
        .register-card .form-control.is-invalid,
        .register-card .form-select.is-invalid {
            border-color: #e53935;
            box-shadow: 0 0 0 4px rgba(229,57,53,0.1);
        }
        .input-group-wrapper {
            position: relative;
        }
        .input-group-wrapper .input-icon {
            position: absolute;
            left: 0.9rem;
            top: 50%;
            transform: translateY(-50%);
            color: #adb5bd;
            font-size: 1rem;
            z-index: 5;
            pointer-events: none;
            transition: color 0.2s;
        }
        .input-group-wrapper:focus-within .input-icon {
            color: var(--campus-green);
        }
        .form-text {
            font-size: 0.75rem;
            color: #9e9e9e;
            margin-top: 0.3rem;
            padding-left: 0.3rem;
        }
        /* 项目选项卡片式 */
        .event-options {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 0.6rem;
            margin-top: 0.25rem;
        }
        .event-option {
            position: relative;
        }
        .event-option input[type="radio"] {
            position: absolute;
            opacity: 0;
            pointer-events: none;
        }
        .event-option label {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.7rem 0.85rem;
            border: 1.5px solid #e8e8e8;
            border-radius: 14px;
            background: #fafafa;
            cursor: pointer;
            font-size: 0.85rem;
            font-weight: 500;
            color: #495057;
            transition: all 0.2s ease;
            user-select: none;
        }
        .event-option label:hover {
            border-color: #a5d6a7;
            background: #f1f8e9;
        }
        .event-option input[type="radio"]:checked + label {
            border-color: var(--campus-green);
            background: var(--campus-light-green);
            color: #1b5e20;
            box-shadow: 0 0 0 3px rgba(46,125,50,0.12);
        }
        .event-option label .event-emoji {
            font-size: 1.2rem;
            flex-shrink: 0;
        }
        .event-option label .event-dist {
            font-size: 0.7rem;
            color: #9e9e9e;
            font-weight: 400;
            display: block;
        }
        @media (max-width: 420px) {
            .event-options {
                grid-template-columns: 1fr;
            }
        }
        /* 提交按钮 */
        .btn-submit {
            width: 100%;
            background: linear-gradient(135deg, var(--campus-green), #1b5e20);
            border: none;
            border-radius: 14px;
            padding: 0.8rem;
            font-weight: 700;
            font-size: 1.05rem;
            color: #fff;
            transition: all 0.25s ease;
            letter-spacing: 0.5px;
        }
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 28px rgba(46,125,50,0.35);
            color: #fff;
        }
        .btn-submit:active {
            transform: translateY(0);
        }
        .btn-submit:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }
        /* 成功提示 */
        .success-card {
            display: none;
            text-align: center;
            padding: 2.5rem 1.5rem;
        }
        .success-card .checkmark {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: linear-gradient(135deg, #66bb6a, #43a047);
            color: #fff;
            font-size: 2.5rem;
            margin-bottom: 1.25rem;
            box-shadow: 0 8px 24px rgba(76,175,80,0.3);
            animation: popIn 0.5s cubic-bezier(0.68, -0.55, 0.27, 1.55);
        }
        @keyframes popIn {
            0% { transform: scale(0); opacity: 0; }
            100% { transform: scale(1); opacity: 1; }
        }
        .success-card h3 {
            font-weight: 700;
            color: #1b5e20;
            margin-bottom: 0.5rem;
        }
        .success-card p {
            color: #6c757d;
            font-size: 0.9rem;
            margin-bottom: 1.5rem;
        }
        .success-card .btn-new {
            border-radius: 12px;
            padding: 0.6rem 2rem;
            font-weight: 600;
            border: 1.5px solid #e0e0e0;
            color: #495057;
            background: #fff;
            transition: all 0.2s;
        }
        .success-card .btn-new:hover {
            background: #f8f9fa;
            border-color: #adb5bd;
        }
        /* 底部 */
        .footer-text {
            text-align: center;
            margin-top: 1.5rem;
            color: #adb5bd;
            font-size: 0.8rem;
        }
        .footer-text i {
            color: #e53935;
        }
        /* 加载状态 */
        .spinner-submit {
            display: none;
        }
        .btn-submit.loading .btn-text { display: none; }
        .btn-submit.loading .spinner-submit { display: inline-block; }
        /* 消息提醒 */
        .alert-toast {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 9999;
            min-width: 280px;
            border-radius: 14px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.1);
            animation: slideInRight 0.3s ease;
        }
        @keyframes slideInRight {
            from { transform: translateX(100%); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }
    </style>
</head>
<body>

<!-- 消息提示 -->
<c:if test="${not empty param.success}">
    <div class="alert alert-success alert-dismissible fade show alert-toast" role="alert">
        <i class="fas fa-check-circle me-2"></i> 报名成功！我们已收到您的信息。
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
<c:if test="${not empty param.error}">
    <div class="alert alert-danger alert-dismissible fade show alert-toast" role="alert">
        <i class="fas fa-exclamation-circle me-2"></i> 报名失败，请重试或联系管理员。
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<div class="register-wrapper">
    <!-- 顶部图标标题 -->
    <div class="hero-icon">
        <div class="icon-circle">
            <i class="fas fa-running"></i>
        </div>
        <h1>校园马拉松</h1>
        <p><i class="fas fa-location-dot me-1"></i> 青春赛道 · 等你来跑</p>
    </div>

    <!-- 报名表单卡片 -->
    <div class="register-card" id="formCard">
        <form id="registerForm" action="${pageContext.request.contextPath}/registration/" method="post" novalidate>
            <!-- 姓名 -->
            <div class="mb-3">
                <label class="form-label" for="name">
                    <i class="fas fa-user me-1" style="color:var(--campus-green);"></i>姓名 <span class="required">*</span>
                </label>
                <div class="input-group-wrapper">
                    <i class="fas fa-user input-icon"></i>
                    <input type="text" id="name" name="name" class="form-control" placeholder="请输入您的姓名" required maxlength="50">
                </div>
            </div>

            <!-- 学号 -->
            <div class="mb-3">
                <label class="form-label" for="studentId">
                    <i class="fas fa-id-card me-1" style="color:var(--campus-green);"></i>学号 <span class="required">*</span>
                </label>
                <div class="input-group-wrapper">
                    <i class="fas fa-id-card input-icon"></i>
                    <input type="text" id="studentId" name="studentId" class="form-control" placeholder="请输入学号（如 2024001）" required pattern="[A-Za-z0-9]+" maxlength="20">
                </div>
                <div class="form-text"><i class="fas fa-info-circle me-1"></i>仅支持字母和数字</div>
            </div>

            <!-- 手机号 -->
            <div class="mb-3">
                <label class="form-label" for="phone">
                    <i class="fas fa-phone-alt me-1" style="color:var(--campus-green);"></i>手机号 <span class="required">*</span>
                </label>
                <div class="input-group-wrapper">
                    <i class="fas fa-phone-alt input-icon"></i>
                    <input type="tel" id="phone" name="phone" class="form-control" placeholder="请输入11位手机号码" required pattern="1[3-9]\d{9}" maxlength="11" inputmode="numeric">
                </div>
                <div class="form-text"><i class="fas fa-info-circle me-1"></i>中国大陆手机号码，以1开头</div>
            </div>

            <!-- 参赛项目 (卡片式) -->
            <div class="mb-4">
                <label class="form-label" style="display:block; margin-bottom:0.6rem;">
                    <i class="fas fa-flag-checkered me-1" style="color:var(--campus-green);"></i>参赛项目 <span class="required">*</span>
                </label>
                <div class="event-options">
                    <div class="event-option">
                        <input type="radio" name="eventCategory" id="evt5km" value="5km" checked>
                        <label for="evt5km">
                            <span class="event-emoji">🚶</span>
                            <span>5公里迷你<span class="event-dist">· 入门级</span></span>
                        </label>
                    </div>
                    <div class="event-option">
                        <input type="radio" name="eventCategory" id="evt10km" value="10km">
                        <label for="evt10km">
                            <span class="event-emoji">🏃</span>
                            <span>10公里健康跑<span class="event-dist">· 进阶级</span></span>
                        </label>
                    </div>
                    <div class="event-option">
                        <input type="radio" name="eventCategory" id="evtHalf" value="half">
                        <label for="evtHalf">
                            <span class="event-emoji">🏅</span>
                            <span>半程马拉松<span class="event-dist">· 21.0975km</span></span>
                        </label>
                    </div>
                    <div class="event-option">
                        <input type="radio" name="eventCategory" id="evtFull" value="full">
                        <label for="evtFull">
                            <span class="event-emoji">🏆</span>
                            <span>全程马拉松<span class="event-dist">· 42.195km</span></span>
                        </label>
                    </div>
                </div>
            </div>

            <!-- 提交按钮 -->
            <button type="submit" class="btn btn-submit" id="submitBtn">
                <span class="btn-text"><i class="fas fa-paper-plane me-2"></i>立即报名</span>
                <span class="spinner-submit"><i class="fas fa-spinner fa-spin me-2"></i>提交中...</span>
            </button>
        </form>

        <!-- 报名成功卡片 -->
        <div class="success-card" id="successCard">
            <div class="checkmark">
                <i class="fas fa-check"></i>
            </div>
            <h3><i class="fas fa-heart me-1" style="color:#e53935;"></i> 报名成功！</h3>
            <p>感谢您的参与，我们赛场见！<br>
            <small class="text-muted">请留意后续通知，获取参赛号码和赛事详情</small></p>
            <button type="button" class="btn btn-new" onclick="resetForm()">
                <i class="fas fa-redo me-1"></i> 继续报名
            </button>
        </div>
    </div>

    <div class="footer-text">
        <i class="fas fa-heart me-1"></i> 青春飞扬 · 奔跑不息
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
(function() {
    'use strict';

    const form = document.getElementById('registerForm');
    const submitBtn = document.getElementById('submitBtn');
    const formCard = document.getElementById('formCard');
    const successCard = document.getElementById('successCard');

    // 客户端验证
    function validateField(id, test) {
        var el = document.getElementById(id);
        if (!test(el.value)) {
            el.classList.add('is-invalid');
            return false;
        }
        el.classList.remove('is-invalid');
        return true;
    }

    form.addEventListener('submit', function(e) {
        e.preventDefault();

        // 验证
        var valid = true;
        if (!validateField('name', function(v) { return v.trim().length > 0; })) valid = false;
        if (!validateField('studentId', function(v) { return /^[A-Za-z0-9]+$/.test(v.trim()); })) valid = false;
        if (!validateField('phone', function(v) { return /^1[3-9]\d{9}$/.test(v.trim()); })) valid = false;

        if (!valid) return;

        // 提交状态
        submitBtn.disabled = true;
        submitBtn.classList.add('loading');

        var formData = new FormData(form);

        fetch('${pageContext.request.contextPath}/registration/', {
            method: 'POST',
            body: new URLSearchParams(formData)
        }).then(function(response) {
            if (response.ok || response.redirected) {
                // 提交成功 — 显示成功卡片
                form.style.display = 'none';
                successCard.style.display = 'block';
                // 清除所有验证状态
                document.querySelectorAll('.is-invalid').forEach(function(el) {
                    el.classList.remove('is-invalid');
                });
            } else {
                throw new Error('提交失败');
            }
        }).catch(function(err) {
            // 尝试用传统方式提交（fallback）
            form.submit();
        }).finally(function() {
            submitBtn.disabled = false;
            submitBtn.classList.remove('loading');
        });
    });

    // 实时清除验证错误
    document.querySelectorAll('#registerForm .form-control').forEach(function(el) {
        el.addEventListener('input', function() {
            this.classList.remove('is-invalid');
        });
    });

    window.resetForm = function() {
        form.reset();
        form.style.display = 'block';
        successCard.style.display = 'none';
        document.querySelectorAll('.is-invalid').forEach(function(el) {
            el.classList.remove('is-invalid');
        });
        // 默认选中5km
        document.getElementById('evt5km').checked = true;
    };

    // 自动隐藏 toast 消息
    setTimeout(function() {
        var alerts = document.querySelectorAll('.alert-toast');
        alerts.forEach(function(alert) {
            var bsAlert = new bootstrap.Alert(alert);
            bsAlert.close();
        });
    }, 4000);
})();
</script>
</body>
</html>
