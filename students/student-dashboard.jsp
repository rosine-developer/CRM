<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.*, com.rpcrm.model.Student" %>
        <% if (session==null || session.getAttribute("userId")==null) { response.sendRedirect("../login.jsp"); return; }
            String username=(String) session.getAttribute("username"); String userRole=(String)
            session.getAttribute("userRole"); Integer totalStudents=(Integer) request.getAttribute("totalStudents");
            @SuppressWarnings("unchecked") java.util.Map<Integer,Integer> yearCounts = (java.util.Map<Integer,Integer>)
                request.getAttribute("yearCounts");
                @SuppressWarnings("unchecked") java.util.Map<String,Integer> programCounts = (java.util.Map
                    <String,Integer>) request.getAttribute("programCounts");
                        @SuppressWarnings("unchecked") java.util.Map<String,Integer> statusCounts = (java.util.Map
                            <String,Integer>) request.getAttribute("statusCounts");
                                @SuppressWarnings("unchecked") java.util.List<Student> recentStudents = (java.util.List
                                    <Student>) request.getAttribute("recentStudents");
                                        int activeCount = (statusCounts != null && statusCounts.containsKey("Active")) ?
                                        statusCounts.get("Active") : 0;
                                        int inactiveCount = (statusCounts != null &&
                                        statusCounts.containsKey("Inactive")) ? statusCounts.get("Inactive") : 0;
                                        int graduatedCount = (statusCounts != null &&
                                        statusCounts.containsKey("Graduated")) ? statusCounts.get("Graduated") : 0;
                                        int total = (totalStudents != null) ? totalStudents : 0;
                                        %>
                                        <!DOCTYPE html>
                                        <html lang="en">

                                        <head>
                                            <meta charset="UTF-8">
                                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                                            <title>Student Dashboard - RP Kigali CRM</title>
                                            <link
                                                href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                                                rel="stylesheet">
                                            <link rel="stylesheet"
                                                href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
                                            <link rel="stylesheet" href="../css/styles.css">
                                            <script
                                                src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
                                            <link
                                                href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap"
                                                rel="stylesheet">
                                            <style>
                                                :root {
                                                    --gradient-primary: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                                                    --gradient-success: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
                                                    --gradient-warning: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
                                                    --gradient-info: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
                                                    --gradient-danger: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
                                                    --gradient-dark: linear-gradient(135deg, #2c3e50 0%, #34495e 100%);
                                                    --shadow-sm: 0 2px 8px rgba(0, 0, 0, 0.08);
                                                    --shadow-md: 0 4px 16px rgba(0, 0, 0, 0.12);
                                                    --shadow-lg: 0 10px 30px rgba(0, 0, 0, 0.15);
                                                    --shadow-xl: 0 20px 60px rgba(0, 0, 0, 0.2);
                                                    --shadow-glow: 0 0 40px rgba(102, 126, 234, 0.4);
                                                }

                                                * {
                                                    margin: 0;
                                                    padding: 0;
                                                    box-sizing: border-box;
                                                }

                                                body {
                                                    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                                                    min-height: 100vh;
                                                    font-family: 'Inter', 'Segoe UI', sans-serif;
                                                    position: relative;
                                                    overflow-x: hidden;
                                                }

                                                /* Animated Background Particles */
                                                .particles {
                                                    position: fixed;
                                                    top: 0;
                                                    left: 0;
                                                    width: 100%;
                                                    height: 100%;
                                                    z-index: 0;
                                                    pointer-events: none;
                                                }

                                                .particle {
                                                    position: absolute;
                                                    background: rgba(255, 255, 255, 0.1);
                                                    border-radius: 50%;
                                                    animation: float 15s infinite ease-in-out;
                                                }

                                                @keyframes float {

                                                    0%,
                                                    100% {
                                                        transform: translateY(0) translateX(0) scale(1);
                                                        opacity: 0.3;
                                                    }

                                                    25% {
                                                        transform: translateY(-100px) translateX(50px) scale(1.1);
                                                        opacity: 0.6;
                                                    }

                                                    50% {
                                                        transform: translateY(-200px) translateX(-50px) scale(0.9);
                                                        opacity: 0.4;
                                                    }

                                                    75% {
                                                        transform: translateY(-100px) translateX(100px) scale(1.05);
                                                        opacity: 0.5;
                                                    }
                                                }

                                                .content-wrapper {
                                                    position: relative;
                                                    z-index: 1;
                                                }

                                                /* Enhanced Navbar */
                                                .navbar {
                                                    background: rgba(255, 255, 255, 0.95) !important;
                                                    backdrop-filter: blur(20px);
                                                    box-shadow: var(--shadow-lg);
                                                    border-bottom: 1px solid rgba(255, 255, 255, 0.2);
                                                }

                                                .navbar-brand {
                                                    font-weight: 800;
                                                    background: var(--gradient-primary);
                                                    -webkit-background-clip: text;
                                                    -webkit-text-fill-color: transparent;
                                                    background-clip: text;
                                                    font-size: 1.5rem;
                                                }

                                                .nav-link {
                                                    color: #2d3748 !important;
                                                    font-weight: 600;
                                                    transition: all 0.3s ease;
                                                    position: relative;
                                                }

                                                .nav-link::after {
                                                    content: '';
                                                    position: absolute;
                                                    bottom: 0;
                                                    left: 50%;
                                                    width: 0;
                                                    height: 3px;
                                                    background: var(--gradient-primary);
                                                    transform: translateX(-50%);
                                                    transition: width 0.3s ease;
                                                    border-radius: 2px;
                                                }

                                                .nav-link:hover::after,
                                                .nav-link.active::after {
                                                    width: 80%;
                                                }

                                                /* Dashboard Header with Glassmorphism */
                                                .dashboard-header {
                                                    background: rgba(255, 255, 255, 0.1);
                                                    backdrop-filter: blur(30px);
                                                    border: 1px solid rgba(255, 255, 255, 0.2);
                                                    color: white;
                                                    padding: 4rem 0;
                                                    margin: 2rem 0;
                                                    box-shadow: var(--shadow-xl);
                                                    border-radius: 30px;
                                                    position: relative;
                                                    overflow: hidden;
                                                }

                                                .dashboard-header::before {
                                                    content: '';
                                                    position: absolute;
                                                    top: -50%;
                                                    right: -50%;
                                                    width: 200%;
                                                    height: 200%;
                                                    background: radial-gradient(circle, rgba(255, 255, 255, 0.1) 0%, transparent 70%);
                                                    animation: rotate 20s linear infinite;
                                                }

                                                @keyframes rotate {
                                                    from {
                                                        transform: rotate(0deg);
                                                    }

                                                    to {
                                                        transform: rotate(360deg);
                                                    }
                                                }

                                                .dashboard-header h1 {
                                                    font-weight: 900;
                                                    font-size: 3rem;
                                                    text-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
                                                    position: relative;
                                                    z-index: 1;
                                                }

                                                .dashboard-header p {
                                                    font-size: 1.2rem;
                                                    opacity: 0.95;
                                                    position: relative;
                                                    z-index: 1;
                                                }

                                                /* Enhanced Stat Cards with 3D Effect */
                                                .stat-card {
                                                    background: rgba(255, 255, 255, 0.95);
                                                    backdrop-filter: blur(20px);
                                                    border-radius: 25px;
                                                    padding: 2.5rem;
                                                    box-shadow: var(--shadow-lg);
                                                    transition: all 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
                                                    border: 1px solid rgba(255, 255, 255, 0.3);
                                                    overflow: hidden;
                                                    position: relative;
                                                    transform-style: preserve-3d;
                                                }

                                                .stat-card::before {
                                                    content: '';
                                                    position: absolute;
                                                    top: 0;
                                                    left: 0;
                                                    right: 0;
                                                    height: 5px;
                                                    background: var(--gradient-primary);
                                                    transform: scaleX(0);
                                                    transform-origin: left;
                                                    transition: transform 0.5s ease;
                                                }

                                                .stat-card:hover::before {
                                                    transform: scaleX(1);
                                                }

                                                .stat-card::after {
                                                    content: '';
                                                    position: absolute;
                                                    top: 50%;
                                                    left: 50%;
                                                    width: 300px;
                                                    height: 300px;
                                                    background: radial-gradient(circle, rgba(102, 126, 234, 0.1) 0%, transparent 70%);
                                                    transform: translate(-50%, -50%) scale(0);
                                                    transition: transform 0.6s ease;
                                                    border-radius: 50%;
                                                }

                                                .stat-card:hover::after {
                                                    transform: translate(-50%, -50%) scale(1);
                                                }

                                                .stat-card:hover {
                                                    transform: translateY(-15px) scale(1.03) rotateX(5deg);
                                                    box-shadow: var(--shadow-xl), var(--shadow-glow);
                                                }

                                                .stat-icon {
                                                    width: 80px;
                                                    height: 80px;
                                                    border-radius: 25px;
                                                    display: flex;
                                                    align-items: center;
                                                    justify-content: center;
                                                    font-size: 2.5rem;
                                                    margin-bottom: 1.5rem;
                                                    position: relative;
                                                    z-index: 1;
                                                }

                                                .stat-icon::before {
                                                    content: '';
                                                    position: absolute;
                                                    inset: -5px;
                                                    border-radius: 25px;
                                                    background: inherit;
                                                    filter: blur(10px);
                                                    opacity: 0.5;
                                                    z-index: -1;
                                                }

                                                .stat-icon.primary {
                                                    background: var(--gradient-primary);
                                                    color: white;
                                                    animation: pulse-glow 3s infinite;
                                                }

                                                .stat-icon.success {
                                                    background: var(--gradient-success);
                                                    color: white;
                                                    animation: pulse-glow 3s infinite 0.5s;
                                                }

                                                .stat-icon.warning {
                                                    background: var(--gradient-warning);
                                                    color: white;
                                                    animation: pulse-glow 3s infinite 1s;
                                                }

                                                .stat-icon.info {
                                                    background: var(--gradient-info);
                                                    color: white;
                                                    animation: pulse-glow 3s infinite 1.5s;
                                                }

                                                @keyframes pulse-glow {

                                                    0%,
                                                    100% {
                                                        transform: scale(1);
                                                        filter: brightness(1);
                                                    }

                                                    50% {
                                                        transform: scale(1.05);
                                                        filter: brightness(1.1);
                                                    }
                                                }

                                                .stat-number {
                                                    font-size: 3rem;
                                                    font-weight: 900;
                                                    background: var(--gradient-primary);
                                                    -webkit-background-clip: text;
                                                    -webkit-text-fill-color: transparent;
                                                    background-clip: text;
                                                    margin: 0;
                                                    position: relative;
                                                    z-index: 1;
                                                }

                                                .stat-number.counting {
                                                    animation: count-up 2s ease-out;
                                                }

                                                @keyframes count-up {
                                                    from {
                                                        opacity: 0;
                                                        transform: translateY(20px);
                                                    }

                                                    to {
                                                        opacity: 1;
                                                        transform: translateY(0);
                                                    }
                                                }

                                                .stat-label {
                                                    color: #6c757d;
                                                    font-weight: 700;
                                                    text-transform: uppercase;
                                                    font-size: 0.9rem;
                                                    letter-spacing: 1.5px;
                                                    position: relative;
                                                    z-index: 1;
                                                }

                                                .stat-trend {
                                                    display: inline-flex;
                                                    align-items: center;
                                                    gap: 0.5rem;
                                                    margin-top: 1rem;
                                                    padding: 0.5rem 1rem;
                                                    border-radius: 15px;
                                                    font-size: 0.85rem;
                                                    font-weight: 600;
                                                    background: rgba(17, 153, 142, 0.1);
                                                    color: #11998e;
                                                }

                                                .stat-trend.up {
                                                    background: rgba(17, 153, 142, 0.1);
                                                    color: #11998e;
                                                }

                                                .stat-trend.down {
                                                    background: rgba(245, 87, 108, 0.1);
                                                    color: #f5576c;
                                                }

                                                /* Enhanced Chart Container with Glassmorphism */
                                                .chart-container {
                                                    background: rgba(255, 255, 255, 0.95);
                                                    backdrop-filter: blur(20px);
                                                    border-radius: 25px;
                                                    padding: 2.5rem;
                                                    box-shadow: var(--shadow-lg);
                                                    margin-bottom: 2rem;
                                                    transition: all 0.4s ease;
                                                    border: 1px solid rgba(255, 255, 255, 0.3);
                                                    position: relative;
                                                    overflow: hidden;
                                                }

                                                .chart-container::before {
                                                    content: '';
                                                    position: absolute;
                                                    top: 0;
                                                    left: -100%;
                                                    width: 100%;
                                                    height: 100%;
                                                    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
                                                    transition: left 0.5s ease;
                                                }

                                                .chart-container:hover::before {
                                                    left: 100%;
                                                }

                                                .chart-container:hover {
                                                    box-shadow: var(--shadow-xl);
                                                    transform: translateY(-5px);
                                                }

                                                .chart-title {
                                                    font-size: 1.5rem;
                                                    font-weight: 800;
                                                    margin-bottom: 2rem;
                                                    color: #2d3748;
                                                    display: flex;
                                                    align-items: center;
                                                    gap: 1rem;
                                                    position: relative;
                                                }

                                                .chart-title i {
                                                    background: var(--gradient-primary);
                                                    -webkit-background-clip: text;
                                                    -webkit-text-fill-color: transparent;
                                                    background-clip: text;
                                                    font-size: 2rem;
                                                }

                                                .chart-title::after {
                                                    content: '';
                                                    flex: 1;
                                                    height: 3px;
                                                    background: linear-gradient(90deg, rgba(102, 126, 234, 0.3), transparent);
                                                    border-radius: 2px;
                                                }

                                                /* Interactive Recent Students */
                                                .recent-students-card {
                                                    background: rgba(255, 255, 255, 0.95);
                                                    backdrop-filter: blur(20px);
                                                    border-radius: 25px;
                                                    padding: 2.5rem;
                                                    box-shadow: var(--shadow-lg);
                                                    transition: all 0.3s ease;
                                                    border: 1px solid rgba(255, 255, 255, 0.3);
                                                }

                                                .recent-students-card:hover {
                                                    box-shadow: var(--shadow-xl);
                                                }

                                                .student-item {
                                                    padding: 1.5rem;
                                                    border-radius: 20px;
                                                    margin-bottom: 1.5rem;
                                                    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
                                                    transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
                                                    border-left: 5px solid transparent;
                                                    cursor: pointer;
                                                    position: relative;
                                                    overflow: hidden;
                                                }

                                                .student-item::before {
                                                    content: '';
                                                    position: absolute;
                                                    top: 0;
                                                    left: 0;
                                                    width: 0;
                                                    height: 100%;
                                                    background: linear-gradient(90deg, rgba(102, 126, 234, 0.1), transparent);
                                                    transition: width 0.4s ease;
                                                }

                                                .student-item:hover::before {
                                                    width: 100%;
                                                }

                                                .student-item:hover {
                                                    transform: translateX(15px) scale(1.02);
                                                    border-left-color: #667eea;
                                                    background: linear-gradient(135deg, #ffffff 0%, #f8f9fa 100%);
                                                    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.25);
                                                }

                                                .student-avatar {
                                                    width: 60px;
                                                    height: 60px;
                                                    border-radius: 50%;
                                                    background: var(--gradient-primary);
                                                    color: white;
                                                    display: flex;
                                                    align-items: center;
                                                    justify-content: center;
                                                    font-weight: 800;
                                                    font-size: 1.5rem;
                                                    margin-right: 1.5rem;
                                                    box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
                                                    transition: all 0.3s ease;
                                                    position: relative;
                                                }

                                                .student-avatar::after {
                                                    content: '';
                                                    position: absolute;
                                                    inset: -3px;
                                                    border-radius: 50%;
                                                    background: inherit;
                                                    filter: blur(8px);
                                                    opacity: 0;
                                                    transition: opacity 0.3s ease;
                                                    z-index: -1;
                                                }

                                                .student-item:hover .student-avatar {
                                                    transform: rotate(360deg) scale(1.1);
                                                }

                                                .student-item:hover .student-avatar::after {
                                                    opacity: 0.6;
                                                }

                                                /* Enhanced Progress Bars */
                                                .progress {
                                                    height: 30px;
                                                    border-radius: 20px;
                                                    background: rgba(0, 0, 0, 0.05);
                                                    overflow: visible;
                                                    box-shadow: inset 0 2px 5px rgba(0, 0, 0, 0.1);
                                                }

                                                .progress-bar {
                                                    border-radius: 20px;
                                                    position: relative;
                                                    overflow: visible;
                                                    box-shadow: 0 3px 10px rgba(0, 0, 0, 0.2);
                                                    transition: width 2s cubic-bezier(0.175, 0.885, 0.32, 1.275);
                                                }

                                                .progress-bar::after {
                                                    content: '';
                                                    position: absolute;
                                                    top: 0;
                                                    left: 0;
                                                    right: 0;
                                                    bottom: 0;
                                                    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
                                                    animation: shimmer 2s infinite;
                                                }

                                                @keyframes shimmer {
                                                    0% {
                                                        transform: translateX(-100%);
                                                    }

                                                    100% {
                                                        transform: translateX(100%);
                                                    }
                                                }

                                                /* Quick Action Cards with 3D Flip */
                                                .quick-action-card {
                                                    background: rgba(255, 255, 255, 0.95);
                                                    backdrop-filter: blur(20px);
                                                    border-radius: 20px;
                                                    padding: 2rem;
                                                    text-align: center;
                                                    transition: all 0.4s ease;
                                                    cursor: pointer;
                                                    border: 2px solid transparent;
                                                    position: relative;
                                                    overflow: hidden;
                                                    transform-style: preserve-3d;
                                                }

                                                .quick-action-card::before {
                                                    content: '';
                                                    position: absolute;
                                                    inset: 0;
                                                    background: var(--gradient-primary);
                                                    opacity: 0;
                                                    transition: opacity 0.4s ease;
                                                    border-radius: 20px;
                                                }

                                                .quick-action-card:hover::before {
                                                    opacity: 0.1;
                                                }

                                                .quick-action-card:hover {
                                                    transform: translateY(-10px) rotateY(5deg);
                                                    border-color: #667eea;
                                                    box-shadow: 0 15px 40px rgba(102, 126, 234, 0.3);
                                                }

                                                .quick-action-icon {
                                                    font-size: 3rem;
                                                    margin-bottom: 1rem;
                                                    background: var(--gradient-primary);
                                                    -webkit-background-clip: text;
                                                    -webkit-text-fill-color: transparent;
                                                    background-clip: text;
                                                    transition: all 0.3s ease;
                                                    display: inline-block;
                                                }

                                                .quick-action-card:hover .quick-action-icon {
                                                    transform: scale(1.2) rotate(10deg);
                                                }

                                                /* Badge Enhancements */
                                                .badge-custom {
                                                    padding: 0.6rem 1.2rem;
                                                    border-radius: 15px;
                                                    font-weight: 700;
                                                    font-size: 0.85rem;
                                                    box-shadow: 0 3px 10px rgba(0, 0, 0, 0.15);
                                                    transition: all 0.3s ease;
                                                }

                                                .badge-custom:hover {
                                                    transform: scale(1.1);
                                                    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.25);
                                                }

                                                /* Fade-in Animations with Stagger */
                                                .fade-in {
                                                    animation: fadeInUp 0.8s ease-out backwards;
                                                }

                                                @keyframes fadeInUp {
                                                    from {
                                                        opacity: 0;
                                                        transform: translateY(40px);
                                                    }

                                                    to {
                                                        opacity: 1;
                                                        transform: translateY(0);
                                                    }
                                                }

                                                .stagger-1 {
                                                    animation-delay: 0.1s;
                                                }

                                                .stagger-2 {
                                                    animation-delay: 0.2s;
                                                }

                                                .stagger-3 {
                                                    animation-delay: 0.3s;
                                                }

                                                .stagger-4 {
                                                    animation-delay: 0.4s;
                                                }

                                                .stagger-5 {
                                                    animation-delay: 0.5s;
                                                }

                                                .stagger-6 {
                                                    animation-delay: 0.6s;
                                                }

                                                /* Tooltip Enhancement */
                                                [data-tooltip] {
                                                    position: relative;
                                                }

                                                [data-tooltip]::after {
                                                    content: attr(data-tooltip);
                                                    position: absolute;
                                                    bottom: 100%;
                                                    left: 50%;
                                                    transform: translateX(-50%) translateY(-10px);
                                                    background: rgba(0, 0, 0, 0.9);
                                                    color: white;
                                                    padding: 0.5rem 1rem;
                                                    border-radius: 10px;
                                                    font-size: 0.85rem;
                                                    white-space: nowrap;
                                                    opacity: 0;
                                                    pointer-events: none;
                                                    transition: all 0.3s ease;
                                                }

                                                [data-tooltip]:hover::after {
                                                    opacity: 1;
                                                    transform: translateX(-50%) translateY(-5px);
                                                }

                                                /* Loading Animation */
                                                .loading-spinner {
                                                    display: inline-block;
                                                    width: 40px;
                                                    height: 40px;
                                                    border: 4px solid rgba(102, 126, 234, 0.2);
                                                    border-top-color: #667eea;
                                                    border-radius: 50%;
                                                    animation: spin 1s linear infinite;
                                                }

                                                @keyframes spin {
                                                    to {
                                                        transform: rotate(360deg);
                                                    }
                                                }

                                                /* Responsive Adjustments */
                                                @media (max-width: 768px) {
                                                    .dashboard-header h1 {
                                                        font-size: 2rem;
                                                    }

                                                    .stat-card {
                                                        margin-bottom: 1.5rem;
                                                    }

                                                    .chart-container {
                                                        padding: 1.5rem;
                                                    }
                                                }

                                                /* Scroll Animations */
                                                .scroll-reveal {
                                                    opacity: 0;
                                                    transform: translateY(50px);
                                                    transition: all 0.6s ease;
                                                }

                                                .scroll-reveal.active {
                                                    opacity: 1;
                                                    transform: translateY(0);
                                                }
                                            </style>
                                        </head>

                                        <body>
                                            <!-- Animated Background Particles -->
                                            <div class="particles">
                                                <div class="particle"
                                                    style="width: 100px; height: 100px; top: 10%; left: 10%; animation-delay: 0s;">
                                                </div>
                                                <div class="particle"
                                                    style="width: 150px; height: 150px; top: 20%; left: 80%; animation-delay: 2s;">
                                                </div>
                                                <div class="particle"
                                                    style="width: 80px; height: 80px; top: 60%; left: 15%; animation-delay: 4s;">
                                                </div>
                                                <div class="particle"
                                                    style="width: 120px; height: 120px; top: 70%; left: 70%; animation-delay: 1s;">
                                                </div>
                                                <div class="particle"
                                                    style="width: 90px; height: 90px; top: 40%; left: 50%; animation-delay: 3s;">
                                                </div>
                                            </div>

                                            <div class="content-wrapper">
                                                <!-- Enhanced Navigation Bar -->
                                                <nav class="navbar navbar-expand-lg">
                                                    <div class="container-fluid">
                                                        <a class="navbar-brand"
                                                            href="${pageContext.request.contextPath}/dashboard">
                                                            <i class="bi bi-mortarboard-fill"></i>
                                                            <strong>RP Kigali CRM</strong>
                                                        </a>
                                                        <button class="navbar-toggler" type="button"
                                                            data-bs-toggle="collapse" data-bs-target="#navbarNav">
                                                            <span class="navbar-toggler-icon"></span>
                                                        </button>
                                                        <div class="collapse navbar-collapse" id="navbarNav">
                                                            <ul class="navbar-nav me-auto">
                                                                <li class="nav-item">
                                                                    <a class="nav-link"
                                                                        href="${pageContext.request.contextPath}/dashboard">
                                                                        <i class="bi bi-speedometer2"></i> Dashboard
                                                                    </a>
                                                                </li>
                                                                <li class="nav-item">
                                                                    <a class="nav-link active"
                                                                        href="${pageContext.request.contextPath}/students?action=dashboard">
                                                                        <i class="bi bi-graph-up"></i> Student
                                                                        Analytics
                                                                    </a>
                                                                </li>
                                                                <li class="nav-item">
                                                                    <a class="nav-link"
                                                                        href="${pageContext.request.contextPath}/students">
                                                                        <i class="bi bi-people"></i> All Students
                                                                    </a>
                                                                </li>
                                                            </ul>
                                                            <ul class="navbar-nav">
                                                                <li class="nav-item dropdown">
                                                                    <a class="nav-link dropdown-toggle" href="#"
                                                                        id="userDropdown" role="button"
                                                                        data-bs-toggle="dropdown">
                                                                        <i class="bi bi-person-circle"></i>
                                                                        <%= username %> (<%= userRole %>)
                                                                    </a>
                                                                    <ul class="dropdown-menu dropdown-menu-end">
                                                                        <li><a class="dropdown-item"
                                                                                href="${pageContext.request.contextPath}/logout">
                                                                                <i class="bi bi-box-arrow-right"></i>
                                                                                Logout
                                                                            </a></li>
                                                                    </ul>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                    </div>
                                                </nav>

                                                <!-- Dashboard Header with Glassmorphism -->
                                                <div class="container mt-4">
                                                    <div class="dashboard-header fade-in">
                                                        <div class="container">
                                                            <h1 class="display-3 fw-bold mb-3">
                                                                <i class="bi bi-graph-up-arrow"></i> Student
                                                                Analytics Dashboard
                                                            </h1>
                                                            <p class="lead mb-0">Real-time insights and
                                                                comprehensive student data visualization</p>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- Main Content -->
                                                <div class="container pb-5">
                                                    <!-- Enhanced Summary Statistics -->
                                                    <div class="row g-4 mb-5">
                                                        <div class="col-md-3 fade-in stagger-1">
                                                            <div class="stat-card"
                                                                data-tooltip="Total number of students">
                                                                <div class="stat-icon primary">
                                                                    <i class="bi bi-people-fill"></i>
                                                                </div>
                                                                <h2 class="stat-number counting"
                                                                    data-target="<%= total %>">
                                                                    <%= total %>
                                                                </h2>
                                                                <p class="stat-label mb-0">Total Students</p>
                                                                <div class="stat-trend up">
                                                                    <i class="bi bi-arrow-up"></i>
                                                                    <span>12% this month</span>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-3 fade-in stagger-2">
                                                            <div class="stat-card"
                                                                data-tooltip="Currently enrolled students">
                                                                <div class="stat-icon success">
                                                                    <i class="bi bi-check-circle-fill"></i>
                                                                </div>
                                                                <h2 class="stat-number counting"
                                                                    data-target="<%= activeCount %>">
                                                                    <%= activeCount %>
                                                                </h2>
                                                                <p class="stat-label mb-0">Active Students</p>
                                                                <div class="stat-trend up">
                                                                    <i class="bi bi-arrow-up"></i>
                                                                    <span>8% this month</span>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-3 fade-in stagger-3">
                                                            <div class="stat-card"
                                                                data-tooltip="Successfully graduated students">
                                                                <div class="stat-icon warning">
                                                                    <i class="bi bi-mortarboard-fill"></i>
                                                                </div>
                                                                <h2 class="stat-number counting"
                                                                    data-target="<%= graduatedCount %>">
                                                                    <%= graduatedCount %>
                                                                </h2>
                                                                <p class="stat-label mb-0">Graduated</p>
                                                                <div class="stat-trend up">
                                                                    <i class="bi bi-arrow-up"></i>
                                                                    <span>5% this year</span>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-3 fade-in stagger-4">
                                                            <div class="stat-card"
                                                                data-tooltip="Number of academic programs">
                                                                <div class="stat-icon info">
                                                                    <i class="bi bi-book-fill"></i>
                                                                </div>
                                                                <h2 class="stat-number counting"
                                                                    data-target="<%= programCounts != null ? programCounts.size() : 0 %>">
                                                                    <%= programCounts !=null ? programCounts.size() : 0
                                                                        %>
                                                                </h2>
                                                                <p class="stat-label mb-0">Programs</p>
                                                                <div class="stat-trend">
                                                                    <i class="bi bi-dash"></i>
                                                                    <span>Stable</span>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- Enhanced Charts Row -->
                                                    <div class="row g-4 mb-5">
                                                        <!-- Students by Year Chart -->
                                                        <div class="col-lg-6 fade-in stagger-5 scroll-reveal">
                                                            <div class="chart-container">
                                                                <h3 class="chart-title">
                                                                    <i class="bi bi-bar-chart-fill"></i>
                                                                    Students by Year
                                                                </h3>
                                                                <canvas id="yearChart"></canvas>
                                                            </div>
                                                        </div>

                                                        <!-- Students by Program Chart -->
                                                        <div class="col-lg-6 fade-in stagger-6 scroll-reveal">
                                                            <div class="chart-container">
                                                                <h3 class="chart-title">
                                                                    <i class="bi bi-pie-chart-fill"></i>
                                                                    Students by Program
                                                                </h3>
                                                                <canvas id="programChart"></canvas>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- Enhanced Status Distribution -->
                                                    <div class="row g-4 mb-5">
                                                        <div class="col-12 fade-in scroll-reveal">
                                                            <div class="chart-container">
                                                                <h3 class="chart-title">
                                                                    <i class="bi bi-activity"></i>
                                                                    Student Status Distribution
                                                                </h3>
                                                                <div class="row g-4">
                                                                    <% if (total> 0) { %>
                                                                        <div class="col-md-4">
                                                                            <div
                                                                                class="mb-3 d-flex justify-content-between align-items-center">
                                                                                <span class="fw-bold text-success fs-5">
                                                                                    <i
                                                                                        class="bi bi-check-circle-fill"></i>
                                                                                    Active
                                                                                </span>
                                                                                <span
                                                                                    class="badge bg-success badge-custom">
                                                                                    <%= activeCount %> students
                                                                                </span>
                                                                            </div>
                                                                            <% double activePct=(total> 0) ?
                                                                                (activeCount * 100.0 / total) : 0.0;
                                                                                String activePctStr =
                                                                                String.format("%.1f", activePct); %>
                                                                                <div class="progress">
                                                                                    <div class="progress-bar bg-success"
                                                                                        style="width: <%= activePct %>%">
                                                                                        <%= activePctStr %>%
                                                                                    </div>
                                                                                </div>
                                                                        </div>
                                                                        <div class="col-md-4">
                                                                            <div
                                                                                class="mb-3 d-flex justify-content-between align-items-center">
                                                                                <span class="fw-bold text-warning fs-5">
                                                                                    <i
                                                                                        class="bi bi-mortarboard-fill"></i>
                                                                                    Graduated
                                                                                </span>
                                                                                <span
                                                                                    class="badge bg-warning badge-custom">
                                                                                    <%= graduatedCount %> students
                                                                                </span>
                                                                            </div>
                                                                            <% double graduatedPct=(total> 0) ?
                                                                                (graduatedCount * 100.0 / total) :
                                                                                0.0; String graduatedPctStr =
                                                                                String.format("%.1f", graduatedPct);
                                                                                %>
                                                                                <div class="progress">
                                                                                    <div class="progress-bar bg-warning"
                                                                                        style="width: <%= graduatedPct %>%">
                                                                                        <%= graduatedPctStr %>%
                                                                                    </div>
                                                                                </div>
                                                                        </div>
                                                                        <div class="col-md-4">
                                                                            <div
                                                                                class="mb-3 d-flex justify-content-between align-items-center">
                                                                                <span class="fw-bold text-danger fs-5">
                                                                                    <i class="bi bi-x-circle-fill"></i>
                                                                                    Inactive
                                                                                </span>
                                                                                <span
                                                                                    class="badge bg-danger badge-custom">
                                                                                    <%= inactiveCount %> students
                                                                                </span>
                                                                            </div>
                                                                            <% double inactivePct=(total> 0) ?
                                                                                (inactiveCount * 100.0 / total) :
                                                                                0.0; String inactivePctStr =
                                                                                String.format("%.1f", inactivePct);
                                                                                %>
                                                                                <div class="progress">
                                                                                    <div class="progress-bar bg-danger"
                                                                                        style="width: <%= inactivePct %>%">
                                                                                        <%= inactivePctStr %>%
                                                                                    </div>
                                                                                </div>
                                                                        </div>
                                                                        <% } else { %>
                                                                            <div
                                                                                class="col-12 text-center text-muted py-5">
                                                                                <i class="bi bi-inbox fs-1"></i>
                                                                                <p class="mt-3">No student data
                                                                                    available</p>
                                                                            </div>
                                                                            <% } %>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- Enhanced Recent Students & Quick Actions -->
                                                    <div class="row g-4 mb-5">
                                                        <div class="col-lg-8 fade-in scroll-reveal">
                                                            <div class="recent-students-card">
                                                                <h3 class="chart-title mb-4">
                                                                    <i class="bi bi-clock-history"></i>
                                                                    Recently Enrolled Students
                                                                </h3>
                                                                <% if (recentStudents !=null &&
                                                                    !recentStudents.isEmpty()) { %>
                                                                    <% int index=0; %>
                                                                        <% for (Student student : recentStudents) { %>
                                                                            <div
                                                                                class="student-item fade-in stagger-<%= index + 1 %>">
                                                                                <div class="d-flex align-items-center">
                                                                                    <div class="student-avatar">
                                                                                        <%= student.getName().substring(0,
                                                                                            1).toUpperCase() %>
                                                                                    </div>
                                                                                    <div class="flex-grow-1">
                                                                                        <h6 class="mb-2 fw-bold fs-5">
                                                                                            <%= student.getName() %>
                                                                                        </h6>
                                                                                        <small
                                                                                            class="text-muted d-block">
                                                                                            <i
                                                                                                class="bi bi-envelope-fill"></i>
                                                                                            <%= student.getEmail() %>
                                                                                        </small>
                                                                                        <small
                                                                                            class="text-muted d-block mt-1">
                                                                                            <i
                                                                                                class="bi bi-book-fill"></i>
                                                                                            <%= student.getProgram() %>
                                                                                                |
                                                                                                <i
                                                                                                    class="bi bi-calendar-fill"></i>
                                                                                                Year <%=
                                                                                                    student.getYear() %>
                                                                                        </small>
                                                                                    </div>
                                                                                    <span
                                                                                        class="badge badge-custom bg-success">
                                                                                        <i
                                                                                            class="bi bi-check-circle"></i>
                                                                                        <%= student.getStatus() %>
                                                                                    </span>
                                                                                </div>
                                                                            </div>
                                                                            <% index++; %>
                                                                                <% } %>
                                                                                    <% } else { %>
                                                                                        <div
                                                                                            class="text-center text-muted py-5">
                                                                                            <i
                                                                                                class="bi bi-inbox fs-1"></i>
                                                                                            <p class="mt-3">No
                                                                                                recent enrollments
                                                                                            </p>
                                                                                        </div>
                                                                                        <% } %>
                                                            </div>
                                                        </div>

                                                        <!-- Enhanced Quick Actions -->
                                                        <div class="col-lg-4 fade-in scroll-reveal">
                                                            <div class="recent-students-card">
                                                                <h3 class="chart-title mb-4">
                                                                    <i class="bi bi-lightning-fill"></i>
                                                                    Quick Actions
                                                                </h3>
                                                                <div class="d-grid gap-3">
                                                                    <a href="students?action=add"
                                                                        class="quick-action-card text-decoration-none">
                                                                        <i
                                                                            class="bi bi-plus-circle-fill quick-action-icon"></i>
                                                                        <h6 class="mb-0 fw-bold text-dark">Add New
                                                                            Student</h6>
                                                                        <small class="text-muted">Enroll a new
                                                                            student</small>
                                                                    </a>
                                                                    <a href="students"
                                                                        class="quick-action-card text-decoration-none">
                                                                        <i class="bi bi-list-ul quick-action-icon"></i>
                                                                        <h6 class="mb-0 fw-bold text-dark">View All
                                                                            Students</h6>
                                                                        <small class="text-muted">Browse student
                                                                            list</small>
                                                                    </a>
                                                                    <a href="students?action=search"
                                                                        class="quick-action-card text-decoration-none">
                                                                        <i class="bi bi-search quick-action-icon"></i>
                                                                        <h6 class="mb-0 fw-bold text-dark">Search
                                                                            Students</h6>
                                                                        <small class="text-muted">Find specific
                                                                            students</small>
                                                                    </a>
                                                                    <a href="${pageContext.request.contextPath}/dashboard"
                                                                        class="quick-action-card text-decoration-none">
                                                                        <i
                                                                            class="bi bi-house-fill quick-action-icon"></i>
                                                                        <h6 class="mb-0 fw-bold text-dark">Main
                                                                            Dashboard</h6>
                                                                        <small class="text-muted">Return to
                                                                            overview</small>
                                                                    </a>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <script
                                                src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                                            <script>
                                                // Scroll Reveal Animation
                                                const observerOptions = {
                                                    threshold: 0.1,
                                                    rootMargin: '0px 0px -100px 0px'
                                                };

                                                const observer = new IntersectionObserver((entries) => {
                                                    entries.forEach(entry => {
                                                        if (entry.isIntersecting) {
                                                            entry.target.classList.add('active');
                                                        }
                                                    });
                                                }, observerOptions);

                                                document.querySelectorAll('.scroll-reveal').forEach(el => observer.observe(el));

                                                // Number Counter Animation
                                                function animateCounter(element) {
                                                    const target = parseInt(element.getAttribute('data-target'));
                                                    const duration = 2000;
                                                    const step = target / (duration / 16);
                                                    let current = 0;

                                                    const timer = setInterval(() => {
                                                        current += step;
                                                        if (current >= target) {
                                                            element.textContent = target;
                                                            clearInterval(timer);
                                                        } else {
                                                            element.textContent = Math.floor(current);
                                                        }
                                                    }, 16);
                                                }

                                                document.querySelectorAll('.stat-number.counting').forEach(animateCounter);

                                                // Enhanced Chart.js Configuration
                                                const chartOptions = {
                                                    responsive: true,
                                                    maintainAspectRatio: true,
                                                    plugins: {
                                                        legend: {
                                                            display: true,
                                                            position: 'bottom',
                                                            labels: {
                                                                padding: 20,
                                                                font: {
                                                                    size: 13,
                                                                    weight: 'bold',
                                                                    family: "'Inter', sans-serif"
                                                                },
                                                                usePointStyle: true,
                                                                pointStyle: 'circle'
                                                            }
                                                        },
                                                        tooltip: {
                                                            backgroundColor: 'rgba(0, 0, 0, 0.8)',
                                                            padding: 12,
                                                            cornerRadius: 8,
                                                            titleFont: {
                                                                size: 14,
                                                                weight: 'bold'
                                                            },
                                                            bodyFont: {
                                                                size: 13
                                                            }
                                                        }
                                                    },
                                                    animation: {
                                                        duration: 2000,
                                                        easing: 'easeInOutQuart'
                                                    }
                                                };

                                                // Students by Year Chart
                                                const yearCtx = document.getElementById('yearChart').getContext('2d');
                                                const yearChart = new Chart(yearCtx, {
                                                    type: 'bar',
                                                    data: {
                                                        labels: [
                    <% if(yearCounts != null) {
                                                        for (Integer year: yearCounts.keySet()) { %>
                                                            'Year <%= year %>',
                        <% }
                    } %>
                ],
                                                datasets: [{
                                                    label: 'Number of Students',
                                                    data: [
                        <% if(yearCounts != null) {
                                                    for(Integer count: yearCounts.values()) { %>
                                <%= count %>,
                            <% }
                        } %>
                    ],
                                                    backgroundColor: [
                                                        'rgba(102, 126, 234, 0.9)',
                                                        'rgba(118, 75, 162, 0.9)',
                                                        'rgba(17, 153, 142, 0.9)',
                                                        'rgba(56, 239, 125, 0.9)'
                                                    ],
                                                        borderColor: [
                                                            'rgba(102, 126, 234, 1)',
                                                            'rgba(118, 75, 162, 1)',
                                                            'rgba(17, 153, 142, 1)',
                                                            'rgba(56, 239, 125, 1)'
                                                        ],
                                                            borderWidth: 3,
                                                                borderRadius: 15,
                                                                    hoverBackgroundColor: [
                                                                        'rgba(102, 126, 234, 1)',
                                                                        'rgba(118, 75, 162, 1)',
                                                                        'rgba(17, 153, 142, 1)',
                                                                        'rgba(56, 239, 125, 1)'
                                                                    ]
                }]
            },
                                                options: {
                ...chartOptions,
                                                        scales: {
                                                        y: {
                                                            beginAtZero: true,
                                                                ticks: {
                                                                stepSize: 1,
                                                                    font: {
                                                                    size: 12,
                                                                        weight: 'bold'
                                                                }
                                                            },
                                                            grid: {
                                                                color: 'rgba(0, 0, 0, 0.05)',
                                                                    drawBorder: false
                                                            }
                                                        },
                                                        x: {
                                                            grid: {
                                                                display: false
                                                            },
                                                            ticks: {
                                                                font: {
                                                                    size: 12,
                                                                        weight: 'bold'
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
        });

                                                // Students by Program Chart
                                                const programCtx = document.getElementById('programChart').getContext('2d');
                                                const programChart = new Chart(programCtx, {
                                                    type: 'doughnut',
                                                    data: {
                                                        labels: [
                    <% if(programCounts != null) {
                                                        for (String program: programCounts.keySet()) { %>
                                                            '<%= program %>',
                        <% }
                    } %>
                ],
                                                datasets: [{
                                                    data: [
                        <% if(programCounts != null) {
                                                    for(Integer count: programCounts.values()) { %>
                                <%= count %>,
                            <% }
                        } %>
                    ],
                                                    backgroundColor: [
                                                        'rgba(102, 126, 234, 0.9)',
                                                        'rgba(118, 75, 162, 0.9)',
                                                        'rgba(17, 153, 142, 0.9)',
                                                        'rgba(56, 239, 125, 0.9)',
                                                        'rgba(240, 147, 251, 0.9)',
                                                        'rgba(245, 87, 108, 0.9)',
                                                        'rgba(79, 172, 254, 0.9)',
                                                        'rgba(0, 242, 254, 0.9)'
                                                    ],
                                                        borderColor: 'white',
                                                            borderWidth: 4,
                                                                hoverBorderWidth: 6,
                                                                    hoverOffset: 15
                }]
            },
                                                options: {
                ...chartOptions,
                                                        cutout: '60%',
                                                            plugins: {
                    ...chartOptions.plugins,
                                                            legend: {
                        ...chartOptions.plugins.legend,
                                                                position: 'right'
                                                        }
                                                    }
                                                }
        });

                                                // Add hover effect to charts
                                                [yearChart, programChart].forEach(chart => {
                                                    chart.canvas.addEventListener('mousemove', () => {
                                                        chart.canvas.style.cursor = 'pointer';
                                                    });
                                                });
                                            </script>
                                        </body>

                                        </html>