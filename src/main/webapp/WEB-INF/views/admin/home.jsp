<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Trang quản trị</title>
    <link rel="stylesheet" href="<c:url value='/admin/assets/css/bootstrap.min.css'/>">
    <link rel="stylesheet" href="<c:url value='/admin/font-awesome/4.5.0/css/font-awesome.min.css'/>">
    <link rel="stylesheet" href="<c:url value='/admin/assets/css/ace.min.css'/>">
    <link rel="stylesheet" href="<c:url value='/admin/assets/sweetalert2/sweetalert2.min.css'/>">
    <script src="<c:url value='/admin/assets/js/ace-extra.min.js'/>"></script>
</head>
<body class="no-skin">
<%@ include file="/common/admin/header.jsp" %>

<div class="main-container" id="main-container">
    <%@ include file="/common/admin/menu.jsp" %>

    <div class="main-content">
        <div class="main-content-inner">
            <div class="breadcrumbs ace-save-state" id="breadcrumbs">
                <ul class="breadcrumb">
                    <li>
                        <i class="ace-icon fa fa-home home-icon"></i>
                        <a href="<c:url value='/admin/home'/>">Trang chủ</a>
                    </li>
                </ul>
            </div>
            <div class="page-content">
                <div class="row">
                    <div class="col-xs-12">
                        <div class="page-header">
                            <h1>
                                Trang quản trị
                                <small>
                                    <i class="ace-icon fa fa-angle-double-right"></i>
                                    Tổng quan
                                </small>
                            </h1>
                        </div>
                        <div class="row">
                            <div class="col-xs-12">
                                <div class="widget-box">
                                    <div class="widget-header">
                                        <h4 class="widget-title">
                                            <i class="ace-icon fa fa-home"></i>
                                            Chào mừng đến trang quản trị
                                        </h4>
                                    </div>
                                    <div class="widget-body">
                                        <div class="widget-main">
                                            <p>Chọn chức năng quản lý tài khoản ở menu bên trái để xem và cập nhật tòa nhà.</p>
                                            <a class="btn btn-primary" href="<c:url value='/admin/building-list'/>">
                                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="menu-icon bi bi-building-fill" viewBox="0 0 16 16">
                                                    <path d="M3 0a1 1 0 0 0-1 1v14a1 1 0 0 0 1 1h3v-3.5a.5.5 0 0 1 .5-.5h3a.5.5 0 0 1 .5.5V16h3a1 1 0 0 0 1-1V1a1 1 0 0 0-1-1H3Zm1 2.5a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 .5.5v1a.5.5 0 0 1-.5.5h-1a.5.5 0 0 1-.5-.5v-1Zm3 0a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 .5.5v1a.5.5 0 0 1-.5.5h-1a.5.5 0 0 1-.5-.5v-1Zm3.5-.5h1a.5.5 0 0 1 .5.5v1a.5.5 0 0 1-.5.5h-1a.5.5 0 0 1-.5-.5v-1a.5.5 0 0 1 .5-.5ZM4 5.5a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 .5.5v1a.5.5 0 0 1-.5.5h-1a.5.5 0 0 1-.5-.5v-1ZM7.5 5h1a.5.5 0 0 1 .5.5v1a.5.5 0 0 1-.5.5h-1a.5.5 0 0 1-.5-.5v-1a.5.5 0 0 1 .5-.5Zm2.5.5a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 .5.5v1a.5.5 0 0 1-.5.5h-1a.5.5 0 0 1-.5-.5v-1ZM4.5 8h1a.5.5 0 0 1 .5.5v1a.5.5 0 0 1-.5.5h-1a.5.5 0 0 1-.5-.5v-1a.5.5 0 0 1 .5-.5Zm2.5.5a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 .5.5v1a.5.5 0 0 1-.5.5h-1a.5.5 0 0 1-.5-.5v-1Zm3.5-.5h1a.5.5 0 0 1 .5.5v1a.5.5 0 0 1-.5.5h-1a.5.5 0 0 1-.5-.5v-1a.5.5 0 0 1 .5-.5Z"/>
                                                </svg>
                                                Danh sách tòa nhà
                                            </a>
                                        </div>

                                        <div class="widget-main">
                                            <p>Chọn chức năng quản lý tài khoản ở menu bên trái để xem và cập nhật tài khoản.</p>
                                            <a class="btn btn-primary" href="<c:url value='/admin/user-list'/>">
                                                <i class="ace-icon glyphicon glyphicon-lock"></i>
                                                Danh sách tài khoản
                                            </a>
                                        </div>

                                        <div class="widget-main">
                                            <p>Chọn chức năng quản lý tài khoản ở menu bên trái để xem và cập nhật khách hàng.</p>
                                            <a class="btn btn-primary" href="<c:url value='/admin/customer-list'/>">
                                                <i class="ace-icon fa fa-users"></i>
                                                Danh sách khách hàng
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <%@ include file="/common/admin/footer.jsp" %>

    <a href="#" id="btn-scroll-up" class="btn-scroll-up btn btn-sm btn-inverse display">
        <i class="ace-icon fa fa-angle-double-up icon-only bigger-110"></i>
    </a>
</div>

<script src="<c:url value='/admin/assets/js/jquery.min.js'/>"></script>
<script src="<c:url value='/admin/assets/js/bootstrap.min.js'/>"></script>
<script src="<c:url value='/admin/assets/js/ace-elements.min.js'/>"></script>
<script src="<c:url value='/admin/assets/js/ace.min.js'/>"></script>
</body>
</html>
