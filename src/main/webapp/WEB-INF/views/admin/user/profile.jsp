<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="/common/taglib.jsp" %>
<c:url var="formUrl" value="/api/user"/>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Thông tin tài khoản</title>
    <link rel="stylesheet" href="<c:url value='/admin/assets/css/bootstrap.min.css'/>">
    <link rel="stylesheet" href="<c:url value='/admin/font-awesome/4.5.0/css/font-awesome.min.css'/>">
    <link rel="stylesheet" href="<c:url value='/admin/assets/css/ace.min.css'/>">
    <script src="<c:url value='/admin/assets/js/jquery.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace-extra.min.js'/>"></script>
</head>
<body class="no-skin">
<%@ include file="/common/admin/header.jsp" %>

<div class="main-container" id="main-container">
    <%@ include file="/common/admin/menu.jsp" %>

    <div class="main-content">
        <div class="main-content-inner">
            <div class="breadcrumbs" id="breadcrumbs">
                <ul class="breadcrumb">
                    <li>
                        <i class="ace-icon fa fa-home home-icon"></i>
                        <a href="<c:url value='/admin/home'/>">Trang chủ</a>
                    </li>
                    <li class="active">Thông tin tài khoản</li>
                </ul>
            </div>
            <div class="page-content">
                <div class="row">
                    <div class="col-xs-12">
                        <c:if test="${not empty messageResponse}">
                            <div class="alert alert-block alert-${alert}">
                                <button type="button" class="close" data-dismiss="alert">
                                    <i class="ace-icon fa fa-times"></i>
                                </button>
                                ${messageResponse}
                            </div>
                        </c:if>

                        <div class="widget-box">
                            <div class="widget-header">
                                <h4 class="widget-title">Thông tin tài khoản</h4>
                            </div>
                            <div class="widget-body">
                                <div class="widget-main">
                                    <form:form id="formEdit" cssClass="form-horizontal" modelAttribute="model">
                                        <div class="form-group">
                                            <label class="col-sm-3 control-label no-padding-right">Tên đăng nhập</label>
                                            <div class="col-sm-9">
                                                <form:input path="userName" id="userName"
                                                            cssClass="form-control" disabled="true"/>
                                            </div>
                                        </div>
                                        <div class="space-4"></div>
                                        <div class="form-group">
                                            <label class="col-sm-3 control-label no-padding-right">Tên đầy đủ</label>
                                            <div class="col-sm-9">
                                                <form:input path="fullName" id="fullName" cssClass="form-control"/>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <div class="col-sm-offset-3 col-sm-9">
                                                <input type="button" class="btn btn-warning"
                                                       value="Cập nhật người dùng" id="btnUpdateUser"/>
                                            </div>
                                        </div>
                                        <form:hidden path="id" id="userId"/>
                                    </form:form>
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

<script src="<c:url value='/admin/assets/js/bootstrap.min.js'/>"></script>
<script src="<c:url value='/admin/assets/js/ace-elements.min.js'/>"></script>
<script src="<c:url value='/admin/assets/js/ace.min.js'/>"></script>
<script>
    $("#btnUpdateUser").click(function (event) {
        event.preventDefault();
        if ($('#userId').val() !== "") {
            updateInfo({fullName: $('#fullName').val()}, $('#userName').val());
        }
    });

    function updateInfo(data, username) {
        $.ajax({
            url: '${formUrl}/profile/' + encodeURIComponent(username),
            type: 'PUT',
            dataType: 'json',
            contentType: 'application/json',
            data: JSON.stringify(data),
            success: function (res) {
                window.location.href = "<c:url value='/admin/profile-'/>"
                    + encodeURIComponent(res.userName) + "?message=update_success";
            },
            error: function () {
                window.location.href = "<c:url value='/admin/profile-'/>"
                    + encodeURIComponent(username) + "?message=error_system";
            }
        });
    }
</script>
</body>
</html>
