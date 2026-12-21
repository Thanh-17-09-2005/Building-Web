<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="/common/taglib.jsp" %>
<c:url var="formUrl" value="/api/user"/>
<c:url var="loadingImage" value="/img/loading.gif"/>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Thông tin người dùng</title>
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
                    <c:if test="${not empty model.id}">
                        <li class="active">Chỉnh sửa người dùng</li>
                    </c:if>
                    <c:if test="${empty model.id}">
                        <li class="active">Thêm người dùng</li>
                    </c:if>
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
                                <c:choose>
                                    <c:when test="${not empty model.id}">
                                        <h4 class="widget-title">Chỉnh sửa người dùng</h4>
                                    </c:when>
                                    <c:otherwise>
                                        <h4 class="widget-title">Thêm người dùng</h4>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="widget-body">
                                <div class="widget-main">
                                    <form:form id="formEdit" cssClass="form-horizontal" modelAttribute="model">
                                        <div id="profile">
                                            <div class="form-group">
                                                <label class="col-sm-3 control-label no-padding-right">Vai trò</label>
                                                <div class="col-sm-9">
                                                    <form:select path="roleCode" id="roleCode" cssClass="form-control">
                                                        <form:option value="" label="--- Chọn vai trò ---"/>
                                                        <form:options items="${model.roleDTOs}"/>
                                                    </form:select>
                                                </div>
                                            </div>
                                            <div class="space-4"></div>
                                            <div class="form-group">
                                                <label class="col-sm-3 control-label no-padding-right">Tên đăng nhập</label>
                                                <div class="col-sm-9">
                                                    <c:choose>
                                                        <c:when test="${not empty model.id}">
                                                            <form:input path="userName" id="userName"
                                                                        cssClass="form-control" disabled="true"/>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <form:input path="userName" id="userName"
                                                                        cssClass="form-control"/>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                            <div class="space-4"></div>
                                            <div class="form-group">
                                                <label class="col-sm-3 control-label no-padding-right">Tên đầy đủ</label>
                                                <div class="col-sm-9">
                                                    <form:input path="fullName" id="fullName" cssClass="form-control"/>
                                                </div>
                                            </div>
                                            <div class="space-4"></div>
                                            <div class="form-group">
                                                <div class="col-sm-offset-3 col-sm-9">
                                                    <c:if test="${not empty model.id}">
                                                        <input type="button" class="btn btn-warning"
                                                               value="Cập nhật người dùng" id="btnAddOrUpdateUsers"/>
                                                        <input type="button" class="btn btn-warning"
                                                               value="Reset mật khẩu" id="btnResetPassword"/>
                                                        <input type="button" class="btn btn-warning"
                                                               value="Hủy thao tác" id="cancelBtn"/>
                                                    </c:if>
                                                    <c:if test="${empty model.id}">
                                                        <input type="button" class="btn btn-warning"
                                                               value="Thêm mới người dùng" id="btnAddOrUpdateUsers"/>
                                                        <input type="button" class="btn btn-warning"
                                                               value="Hủy thao tác" id="cancelBtn"/>
                                                    </c:if>
                                                    <img src="${loadingImage}" alt="Đang xử lý"
                                                         style="display: none; height: 100px" id="loading_image">
                                                </div>
                                            </div>
                                            <form:hidden path="id" id="userId"/>
                                        </div>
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
    $("#btnAddOrUpdateUsers").click(function (event) {
        event.preventDefault();
        var formData = $("#formEdit").serializeArray();
        var dataArray = {};
        $.each(formData, function (i, v) {
            dataArray["" + v.name + ""] = v.value;
        });
        if ($('#userId').val() != "") {
            var userId = $('#userId').val();
            var roleCode = dataArray['roleCode'];
            if (roleCode != '') {
                updateUser(dataArray, userId);
            } else {
                window.location.href = "<c:url value='/admin/user-edit-'/>" + userId + "?message=role_require";
            }
        } else {
            var userName = dataArray['userName'];
            var roleCode = dataArray['roleCode'];
            if (userName != '' && roleCode != '') {
                $('#loading_image').show();
                addUser(dataArray);
            } else {
                window.location.href = "<c:url value='/admin/user-edit?message=username_role_require'/>";
            }
        }
    });

    $('#btnResetPassword').click(function (event) {
        event.preventDefault();
        $('#loading_image').show();
        resetPassword($('#userId').val());
    });

    function addUser(data) {
        $.ajax({
            url: '${formUrl}',
            type: 'POST',
            dataType: 'json',
            contentType: 'application/json',
            data: JSON.stringify(data),
            success: function (res) {
                $('#loading_image').hide();
                window.location.href = "<c:url value='/admin/user-edit-'/>" + res.id + "?message=insert_success";
            },
            error: function () {
                window.location.href = "<c:url value='/admin/user-edit?message=error_system'/>";
            }
        });
    }

    function updateUser(data, id) {
        $.ajax({
            url: '${formUrl}/' + id,
            type: 'PUT',
            dataType: 'json',
            contentType: 'application/json',
            data: JSON.stringify(data),
            success: function (res) {
                window.location.href = "<c:url value='/admin/user-edit-'/>" + res.id + "?message=update_success";
            },
            error: function () {
                window.location.href = "<c:url value='/admin/user-edit-'/>" + id + "?message=error_system";
            }
        });
    }

    function resetPassword(id) {
        $.ajax({
            url: '${formUrl}/password/' + id + '/reset',
            type: 'PUT',
            dataType: 'json',
            success: function (res) {
                $('#loading_image').hide();
                window.location.href = "<c:url value='/admin/user-edit-'/>" + res.id + "?message=reset_password_success";
            },
            error: function () {
                window.location.href = "<c:url value='/admin/user-edit-'/>" + id + "?message=error_system";
            }
        });
    }

    $('#cancelBtn').click(function (e) {
            e.preventDefault();

            window.location.href = "/admin/user-list";
        })
</script>
</body>
</html>
