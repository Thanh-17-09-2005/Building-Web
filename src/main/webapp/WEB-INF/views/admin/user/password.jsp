<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="/common/taglib.jsp" %>
<c:url var="changePasswordURL" value="/api/user/change-password"/>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Đổi mật khẩu</title>
    <link rel="stylesheet" href="<c:url value='/admin/assets/css/bootstrap.min.css'/>">
    <link rel="stylesheet" href="<c:url value='/admin/font-awesome/4.5.0/css/font-awesome.min.css'/>">
    <link rel="stylesheet" href="<c:url value='/admin/assets/css/ace.min.css'/>">
    <script src="<c:url value='/admin/assets/js/jquery.min.js'/>"></script>
    <script src="<c:url value='/admin/js/jqueryvalidate/jquery.validate.min.js'/>"></script>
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
                    <li class="active">Đổi mật khẩu</li>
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
                                <h4 class="widget-title">Đổi mật khẩu</h4>
                            </div>
                            <div class="widget-body">
                                <div class="widget-main">
                                    <form id="formChangePassword" class="form-horizontal"
                                          name="formChangePassword">
                                        <div class="form-group">
                                            <label class="col-sm-3 control-label no-padding-right"
                                                   for="oldPassword">Mật khẩu cũ</label>
                                            <div class="col-sm-9">
                                                <input type="password" class="form-control"
                                                       id="oldPassword" name="oldPassword"/>
                                            </div>
                                        </div>
                                        <div class="space-4"></div>
                                        <div class="form-group">
                                            <label class="col-sm-3 control-label no-padding-right"
                                                   for="newPassword">Mật khẩu mới</label>
                                            <div class="col-sm-9">
                                                <input type="password" class="form-control"
                                                       id="newPassword" name="newPassword"/>
                                            </div>
                                        </div>
                                        <div class="space-4"></div>
                                        <div class="form-group">
                                            <label class="col-sm-3 control-label no-padding-right"
                                                   for="confirmPassword">Nhập lại mật khẩu mới</label>
                                            <div class="col-sm-9">
                                                <input type="password" class="form-control"
                                                       id="confirmPassword" name="confirmPassword"/>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <div class="col-sm-offset-3 col-sm-9">
                                                <button type="submit" class="btn btn-warning">
                                                    Đổi mật khẩu
                                                </button>
                                            </div>
                                        </div>
                                        <input type="hidden" value="${model.id}" id="userId"/>
                                    </form>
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
    $(function () {
        $("form[name='formChangePassword']").validate({
            rules: {
                oldPassword: "required",
                newPassword: {
                    required: true,
                    minlength: 6
                },
                confirmPassword: "required"
            },
            messages: {
                oldPassword: "Không bỏ trống",
                newPassword: {
                    required: "Không bỏ trống",
                    minlength: "Mật khẩu tối thiểu 6 kí tự"
                },
                confirmPassword: "Không bỏ trống"
            },
            submitHandler: function () {
                var formData = $('#formChangePassword').serializeArray();
                var dataArray = {};
                $.each(formData, function (i, v) {
                    dataArray[v.name] = v.value;
                });
                changePassword(dataArray, $('#userId').val());
            }
        });
    });

    function changePassword(data, id) {
        $.ajax({
            url: '${changePasswordURL}/' + id,
            type: 'PUT',
            contentType: 'application/json',
            data: JSON.stringify(data),
            success: function (res) {
                if (res === 'update_success') {
                    window.location.href = "<c:url value='/admin/profile-password?message=update_success'/>";
                } else if (res === 'change_password_fail') {
                    window.location.href = "<c:url value='/admin/profile-password?message=change_password_fail'/>";
                }
            },
            error: function () {
                window.location.href = "<c:url value='/admin/profile-password?message=error_system'/>";
            }
        });
    }
</script>
</body>
</html>
