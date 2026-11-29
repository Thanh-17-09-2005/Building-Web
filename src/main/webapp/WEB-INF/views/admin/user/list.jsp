<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@include file="/common/taglib.jsp" %>
<c:url var="formUrl" value="/admin/user-list"/>
<c:url var="formAjax" value="/api/user"/>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>
        <%--<spring:message code="label.user.list"/>--%>
        Danh sách người dùng
    </title>
    <link rel="stylesheet" href="<c:url value='/admin/assets/css/bootstrap.min.css'/>">
    <link rel="stylesheet" href="<c:url value='/admin/font-awesome/4.5.0/css/font-awesome.min.css'/>">
    <link rel="stylesheet" href="<c:url value='/admin/assets/css/ace.min.css'/>">
    <link rel="stylesheet" href="<c:url value='/admin/assets/sweetalert2/sweetalert2.min.css'/>">
    <script src="<c:url value='/admin/assets/js/jquery.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace-extra.min.js'/>"></script>
</head>

<body class="no-skin">
    <%@ include file="/common/admin/header.jsp" %>

    <div class="main-container" id="main-container">
        <%@ include file="/common/admin/menu.jsp" %>

        <div class="main-content">
            <form:form modelAttribute="model" action="${formUrl}" id="listForm" method="GET">
                <div class="main-content-inner">
                    <div class="breadcrumbs" id="breadcrumbs">
                        <script type="text/javascript">
                            try {
                                ace.settings.check('breadcrumbs', 'fixed')
                            } catch (e) {
                            }
                        </script>

                        <ul class="breadcrumb">
                            <li>
                                <i class="ace-icon fa fa-home home-icon"></i>
                                <a href="<c:url value="/admin/home"/>">
                                        <%--<spring:message code="label.home"/>--%>
                                    Trang chủ
                                </a>
                            </li>
                            <li class="active">
                                    <%--<spring:message code="label.user.list"/>--%>
                                Danh sách người dùng
                            </li>
                        </ul>
                        <!-- /.breadcrumb -->
                    </div>
                    <div class="page-content">
                        <div class="row">
                            <div class="col-xs-12">
                                <c:if test="${messageResponse!=null}">
                                    <div class="alert alert-block alert-${alert}">
                                        <button type="button" class="close" data-dismiss="alert">
                                            <i class="ace-icon fa fa-times"></i>
                                        </button>
                                            ${messageResponse}
                                    </div>
                                </c:if>
                                <!-- PAGE CONTENT BEGINS -->
                                <div class="row">
                                    <div class="col-xs-12">
                                        <div class="widget-box table-filter">
                                            <div class="widget-header">
                                                <h4 class="widget-title">
                                                        <%--<spring:message code="label.search"/>--%>
                                                    Tìm kiếm
                                                </h4>
                                                <div class="widget-toolbar">
                                                    <a href="#" data-action="collapse">
                                                        <i class="ace-icon fa fa-chevron-up"></i>
                                                    </a>
                                                </div>
                                            </div>
                                            <div class="widget-body">
                                                <div class="widget-main">
                                                    <div class="form-horizontal">
                                                        <div class="form-group">
                                                            <label class="col-sm-2 control-label">
                                                                    <%--<spring:message code="label.search.value"/>--%>
                                                                Giá trị cần tìm
                                                            </label>
                                                            <div class="col-sm-8">
                                                                <div class="fg-line">
                                                                    <form:input path="searchValue" cssClass="form-control input-sm"/>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="form-group">
                                                            <label class="col-sm-2 control-label"></label>
                                                            <div class="col-sm-8">
                                                                <button id="btnSearch" type="button"
                                                                        class="btn btn-sm btn-success">
                                                                        <%--spring:message code="label.search"/>--%>
                                                                    Tìm kiếm
                                                                    <i class="ace-icon fa fa-arrow-right icon-on-right bigger-110"></i>
                                                                </button>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="table-btn-controls">
                                            <div class="pull-right tableTools-container">
                                                <div class="dt-buttons btn-overlap btn-group">
                                                    <a flag="info"
                                                    class="dt-button buttons-colvis btn btn-white btn-primary btn-bold"
                                                    data-toggle="tooltip"
                                                        <%--title='<spring:message code="label.user.add"/>'--%>
                                                    title="Thêm người dùng"
                                                    href='<c:url value="/admin/user-edit"/>'>
                                                                    <span>
                                                                        <i class="fa fa-plus-circle bigger-110 purple"></i>
                                                                    </span>
                                                    </a>
                                                    <button id="btnDelete" type="button" disabled
                                                            class="dt-button buttons-html5 btn btn-white btn-primary btn-bold"
                                                            data-toggle="tooltip"
                                                            title="Xóa bài viết" onclick="warningBeforeDelete()">
                                                                    <span>
                                                                        <i class="fa fa-trash-o bigger-110 pink"></i>
                                                                    </span>
                                                    </button>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-xs-12">
                                        <div class="table-responsive">
                                            <table id="tableList"
                                                class="table table-fcv-ace table-striped table-bordered table-hover dataTable no-footer"
                                                style="margin: 3em 0 1.5em;">
                                                <thead>
                                                <tr>
                                                    <th class="center select-cell">
                                                        <input type="checkbox" id="checkAll" class="check-box-element">
                                                    </th>
                                                    <th class="text-left">Tên</th>
                                                    <th class="text-left">Họ tên</th>
                                                    <th class="col-actions">Thao tác</th>
                                                </tr>
                                                </thead>
                                                <tbody>
                                                <c:forEach items="${model.listResult}" var="tableList">
                                                    <tr>
                                                        <td class="center select-cell">
                                                            <input type="checkbox" name="checkList" value="${tableList.id}"
                                                                id="checkbox_${tableList.id}" class="check-box-element"/>
                                                        </td>
                                                        <td>${tableList.userName}</td>
                                                        <td>${tableList.fullName}</td>
                                                        <td>
                                                            <c:if test="${tableList.roleCode != 'MANAGER'}">
                                                                <a class="btn btn-sm btn-primary btn-edit" data-toggle="tooltip"
                                                                title="Cập nhật người dùng"
                                                                href='<c:url value="/admin/user-edit-${tableList.id}"/>'>
                                                                    <i class="fa fa-pencil-square-o" aria-hidden="true"></i>
                                                                </a>
                                                            </c:if>
                                                            <c:if test="${tableList.roleCode == 'MANAGER'}">
                                                                <p>Không được thao tác</p>
                                                            </c:if>
                                                        </td>
                                                    </tr>
                                                </c:forEach>
                                                </tbody>
                                            </table>
                                            <c:if test="${model.totalPages > 1}">
                                                <c:url var="previousPageUrl" value="/admin/user-list">
                                                    <c:param name="page" value="${model.page - 1}"/>
                                                    <c:param name="searchValue" value="${model.searchValue}"/>
                                                </c:url>
                                                <c:url var="nextPageUrl" value="/admin/user-list">
                                                    <c:param name="page" value="${model.page + 1}"/>
                                                    <c:param name="searchValue" value="${model.searchValue}"/>
                                                </c:url>
                                                <nav aria-label="Phân trang danh sách tài khoản">
                                                    <ul class="pagination">
                                                        <c:if test="${model.page > 1}">
                                                            <li><a href="${previousPageUrl}" aria-label="Trang trước">&laquo;</a></li>
                                                        </c:if>
                                                        <c:forEach begin="1" end="${model.totalPages}" var="pageNumber">
                                                            <c:url var="pageUrl" value="/admin/user-list">
                                                                <c:param name="page" value="${pageNumber}"/>
                                                                <c:param name="searchValue" value="${model.searchValue}"/>
                                                            </c:url>
                                                            <li class="${pageNumber == model.page ? 'active' : ''}">
                                                                <a href="${pageUrl}">${pageNumber}</a>
                                                            </li>
                                                        </c:forEach>
                                                        <c:if test="${model.page < model.totalPages}">
                                                            <li><a href="${nextPageUrl}" aria-label="Trang tiếp">&raquo;</a></li>
                                                        </c:if>
                                                    </ul>
                                                </nav>
                                            </c:if>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </form:form>
        </div>

        <%@ include file="/common/admin/footer.jsp" %>
        <a href="#" id="btn-scroll-up" class="btn-scroll-up btn btn-sm btn-inverse display">
            <i class="ace-icon fa fa-angle-double-up icon-only bigger-110"></i>
        </a>
    </div>

    <script type="text/javascript">
        $(document).ready(function () {
            var someJsVar = "<c:out value='${addOrEditNews}'/>";
            $('#btnSearch').click(function () {
                $('#listForm').submit();
            });
        });

        function warningBeforeDelete() {
            showAlertBeforeDelete(function () {
                var dataArray = $('tbody input[type=checkbox]:checked').map(function () {
                    return $(this).val();
                }).get();
                deleteUser(dataArray);
            });
        }

        function showAlertBeforeDelete(callback) {
            swal({
                title: "Xác nhận xóa",
                text: "Bạn có chắc chắn xóa những dòng đã chọn?",
                type: "warning",
                showCancelButton: true,
                confirmButtonText: "Xác nhận",
                cancelButtonText: "Hủy bỏ"
            }).then(function (result) {
                if (result.value) {
                    callback();
                }
            });
        }

        function deleteUser(data) {
            $.ajax({
                url: '${formAjax}/',
                type: 'DELETE',
                dataType: 'json',
                contentType: 'application/json',
                data: JSON.stringify(data),
                success: function (res) {
                    window.location.href = "<c:url value='/admin/user-list?message=delete_success'/>";
                },
                error: function (res) {
                    console.log(res);
                    window.location.href = "<c:url value='/admin/user-list?message=error_system'/>";
                }
            });
        }
    </script>
    
    <script src="<c:url value='/admin/assets/sweetalert2/sweetalert2.min.js'/>"></script>
    <script src="<c:url value='/admin/js/global_admin_script.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/bootstrap.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace-elements.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace.min.js'/>"></script>
</body>

</html>