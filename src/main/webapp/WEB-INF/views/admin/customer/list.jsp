<%--
  Created by IntelliJ IDEA.
  User: Admin
  Date: 12/11/2026
  Time: 10:55 AM
  To change this template use File | Settings | File Templates.
--%>

<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Danh sách khách hàng</title>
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
                    <script type="text/javascript">
                        try {
                            ace.settings.check('breadcrumbs', 'fixed')
                        } catch (e) {
                        }
                    </script>

                    <ul class="breadcrumb">
                        <li>
                            <i class="ace-icon fa fa-home home-icon"></i>
                            <a href="<c:url value='/admin/home'/>">Trang chủ</a>
                        </li>
                        <li class="active">Quản lý khách hàng</li>
                    </ul><!-- /.breadcrumb -->
                </div>

                <div class="page-content" style="font-family: Arial, Helvetica, sans-serif;">
                    <div class="ace-settings-container" id="ace-settings-container">
                    </div> <!--/.ace-settings-box -->

                    <div class="page-header">
                        <h1>
                            Quản lý khách hàng
                            <small>
                                <%--                        <i class="ace-icon fa fa-angle-double-right"></i>--%>
                                <%--                        overview &amp; stats--%>
                            </small>
                        </h1>
                    </div><!-- /.page-header -->

                    <div class="row">
                        <div class="col-xs-12 ">
                            <div class="widget-box">
                                <div class="widget-header">
                                    <h4 class="widget-title"> Tìm kiếm </h4>

                                    <div class="widget-toolbar">
                                        <a href="#" data-action="collapse">
                                            <i class="ace-icon fa fa-chevron-up"></i>
                                        </a>
                                    </div>
                                </div>

                                <div class="widget-body" style="font-family: Arial, Helvetica, sans-serif;">
                                    <div class="widget-main">
                                        <form:form modelAttribute="customerSearch" method="get" action="/admin/customer-list" id="listForm">
                                            <div class="row">
                                                <div class="form-group">
                                                    <div class="col-xs-12">
                                                        <div class="col-sm-4">
                                                            <label class="name">Tên khách hàng</label>
                                                                <%--                                                <input type="text" id="name" class="form-control" name="" >--%>
                                                            <form:input path="customerName" cssClass="form-control"/>
                                                        </div>
                                                        <div class="col-sm-4">
                                                            <label for="form-field-8">Di động</label>
                                                                <%--                                                <input type="number" class="form-control" name="" id="">--%>
                                                            <form:input path="phone" cssClass="form-control"/>
                                                        </div>
                                                        <div class="col-sm-4">
                                                            <label for="form-field-9" class="name"> Email </label>
                                                                <%--                                                <input type="number" name="" id="" class="form-control">--%>
                                                            <form:input path="email" cssClass="form-control"/>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="form-group">
                                                    <div class="col-xs-12">
                                                        <div class="col-sm-4">
                                                            <security:authorize access="hasRole('MANAGER')">
                                                                <label for="" class="name"> Chọn nhân viên</label>
                                                                <form:select path="staffId" cssClass="form-control">
                                                                    <form:option value="" label="--- Chọn nhân viên ---"/>
                                                                    <form:options items="${staffs}"/>
                                                                </form:select>
                                                            </security:authorize>
            <%--                                                <select name="" id="" class="form-control">--%>
            <%--                                                    <option value=""> -- Chọn Nhân Viên --</option>--%>
            <%--                                                    <option value=""> Trọng</option>--%>
            <%--                                                    <option value=""> Bình</option>--%>
            <%--                                                    <option value=""> Kha</option>--%>
            <%--                                                    <option value=""> Mạnh</option>--%>
            <%--                                                </select>--%>
                                                                <%--                                            </div>--%>
                                                        </div>
            <%--                                        </div>--%>

            <%--                                            <div class="form-group">--%>
                                                                <%--                                        </div>--%>
            <%--                                            </div>--%>
                                                    </div>
                                                </div>

                                                <div class="form-group">
                                                    <div class="col-xs-12">
                                                        <div class="col-xs-12 text-right">
                                                            <button class="btn btn-xs btn-info" id="btnSearchCustomer">
                                                                <i class="ace-icon glyphicon glyphicon-search"></i>
                                                                Tìm kiếm
                                                            </button>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- <div class="pull-right">
                                                            <button>
                                                                <i class="bi bi-building-add"></i>
                                                            </button>
                                                        </div> -->

                                            </div>
                                        </form:form>
                                    </div>

                                    <div class="pull-right" style="margin: 0.5rem 0;">
                                        <a href="<c:url value="/admin/customer-edit"/>">
                                            <button class="btn btn-white btn-success btn-bold" title="Thêm khách hàng">
                                                <svg aria-hidden="true" focusable="false" xmlns="http://www.w3.org/2000/svg" width="16"
                                                     height="16" fill="currentColor" class="bi bi-person-add" viewBox="0 0 16 16">
                                                    <path
                                                        d="M12.5 16a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7m.5-5v1h1a.5.5 0 0 1 0 1h-1v1a.5.5 0 0 1-1 0v-1h-1a.5.5 0 0 1 0-1h1v-1a.5.5 0 0 1 1 0m-2-6a3 3 0 1 1-6 0 3 3 0 0 1 6 0M8 7a2 2 0 1 0 0-4 2 2 0 0 0 0 4">
                                                    </path>
                                                    <path
                                                        d="M8.256 14a4.5 4.5 0 0 1-.229-1.004H3c.001-.246.154-.986.832-1.664C4.484 10.68 5.711 10 8 10q.39 0 .74.025c.226-.341.496-.65.804-.918Q8.844 9.002 8 9c-5 0-6 3-6 4s1 1 1 1z">
                                                    </path>
                                                </svg>
                                            </button>
                                        </a>

                                        <security:authorize access="hasRole('MANAGER')">
                                            <button class="btn btn-white btn-danger btn-bold" title="Xóa tất cả khách hàng" id="btn-deleteCustomer">
                                                <svg aria-hidden="true" focusable="false" xmlns="http://www.w3.org/2000/svg" width="16"
                                                     height="16" fill="currentColor" class="bi bi-person-dash" viewBox="0 0 16 16">
                                                    <path
                                                        d="M12.5 16a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7M11 12h3a.5.5 0 0 1 0 1h-3a.5.5 0 0 1 0-1m0-7a3 3 0 1 1-6 0 3 3 0 0 1 6 0M8 7a2 2 0 1 0 0-4 2 2 0 0 0 0 4">
                                                    </path>
                                                    <path
                                                        d="M8.256 14a4.5 4.5 0 0 1-.229-1.004H3c.001-.246.154-.986.832-1.664C4.484 10.68 5.711 10 8 10q.39 0 .74.025c.226-.341.496-.65.804-.918Q8.844 9.002 8 9c-5 0-6 3-6 4s1 1 1 1z">
                                                    </path>
                                                </svg>
                                            </button>
                                        </security:authorize>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div><!-- /.ace-settings-container -->
                </div><!-- /.span -->

                <!-- Danh sách tòa nhà -->
                <!-- PAGE CONTENT BEGINS -->
                <div class="row">
                    <div class="col-xs-12">
                        <display:table name="customerSearch.listResult" requestURI="/admin/customer-list" defaultsort="3" defaultorder="ascending"
                                       size="${customerSearch.totalItems}" pagesize="${customerSearch.maxPageItems}"
                                       id="tableList"
                                       cellspacing="0" cellpadding="0" partialList="true" export="false" sort="external" class="table table-striped table-bordered table-hover"
                                       style="font-family: Arial, Helvetica, sans-serif;">
        <%--                    <thead>--%>
        <%--                    <tr>--%>
        <%--                        <th class="center">--%>
        <%--                            <label class="pos-rel">--%>
        <%--                                <input type="checkbox" class="ace"/>--%>
        <%--                                <span class="lbl"></span>--%>
        <%--                            </label>--%>
        <%--                        </th>--%>
        <%--                        <th> Tên khách hàng</th>--%>
        <%--                        <th> Di động</th>--%>
        <%--                        <th> Email</th>--%>
        <%--                        <th> Nhu cầu</th>--%>
        <%--                        <th> Người thêm</th>--%>
        <%--                        <th> Ngày thêm</th>--%>
        <%--                        <th> Tình trạng</th>--%>
        <%--                        <th>Thao tác</th>--%>
        <%--                    </tr>--%>
        <%--                    </thead>--%>
                            <security:authorize access="hasRole('MANAGER')">
                                <display:column title="
                                    <label class='pos-rel'>
                                        <input type='checkbox' id='checkAll' name='checkList' class='ace'/>
                                        <span class='lbl'></span>
                                    </label>" class="center" headerClass="center">
                                    <label class="pos-rel">
                                        <input type="checkbox" name="checkList" value="${tableList.id}" class="ace"/>
                                        <span class="lbl"></span>
                                    </label>
                                </display:column>
                            </security:authorize>

        <%--                <c:forEach var="item" items="${customers}">--%>
                            <display:column headerClass="text-center" property="fullName" title="Tên khách hàng"/>
                            <display:column headerClass="text-center" class="center" property="phone" title="Di động"/>
                            <display:column headerClass="text-center" property="email" title="Email"/>
                            <display:column headerClass="text-center" property="demand" title="Nhu cầu"/>
                            <display:column headerClass="text-center" property="createdBy" title="Người thêm"/>
                            <display:column headerClass="text-center" class="center" property="createdDate" title="Ngày thêm"/>

                            <display:column headerClass="text-center" class="center" title="Tình trạng" >
                                <c:if test="${tableList.status eq 'DANG_XU_LY'}">
                                    <c:out value="Đang xử lý"/>
                                </c:if>

                                <c:if test="${tableList.status eq 'DA_XU_LY'}">
                                    <c:out value="Đã xử lý"/>
                                </c:if>

                                <c:if test="${tableList.status eq 'CHUA_XU_LY'}">
                                    <c:out value="Chưa xử lý"/>
                                </c:if>
                            </display:column>

                            <display:column headerClass="text-center" class="center" title="Thao tác">
        <%--                    <tbody>--%>
        <%--                    <tr>--%>
        <%--                        <td class="center">--%>
        <%--                            <label class="pos-rel">--%>
        <%--                                <input type="checkbox" value="${item.id}" class="ace"/>--%>
        <%--                                <span class="lbl"></span>--%>
        <%--                            </label>--%>
        <%--                        </td>--%>
        <%--                        <td>${item.fullName}</td>--%>
        <%--                        <td>${item.phone}</td>--%>
        <%--                        <td>${item.email}</td>--%>
        <%--                        <td>${item.demand}</td>--%>
        <%--                        <td>${item.createdBy}</td>--%>
        <%--                        <td>${item.createdDate}</td>--%>
        <%--                        <td>${item.note}</td>--%>

        <%--                        <td>--%>
                                <security:authorize access="hasRole('MANAGER')">
                                    <div class="hidden-sm hidden-xs btn-group" onclick="">
                                        <button class="btn btn-xs btn-success" title="Giao khách hàng" onclick="assignmentCustomer(${tableList.id})">
                                            <i class="ace-icon glyphicon glyphicon-list bigger-120"></i>
                                        </button>
                                    </div>
                                </security:authorize>

                                <a class="btn btn-xs btn-info" title="Sửa thông tin" href="<c:url value="/admin/customer-edit-${tableList.id}"/>">
                                    <i class="ace-icon fa fa-pencil bigger-120"></i>
                                </a>

                                <security:authorize access="hasRole('MANAGER')">
                                    <div class="hidden-sm hidden-xs btn-group" onclick="">
                                        <button class="btn btn-xs btn-danger" onclick="deleteCustomer(${tableList.id})" title="Xóa thông tin">
                                            <i class="ace-icon fa fa-trash-o bigger-120"></i>
                                        </button>
                                    </div>
                                </security:authorize>

                                <div class="hidden-md hidden-lg">
                                    <div class="inline pos-rel">
                                        <button class="btn btn-minier btn-primary dropdown-toggle"
                                                data-toggle="dropdown" data-position="auto">
                                            <i class="ace-icon fa fa-cog icon-only bigger-110"></i>
                                        </button>

                                        <ul class="dropdown-menu dropdown-only-icon dropdown-yellow dropdown-menu-right dropdown-caret dropdown-close">
                                            <li>
                                                <a href="#" class="tooltip-info" data-rel="tooltip" title="View">
                                                    <span class="blue">
                                                        <i class="ace-icon fa fa-search-plus bigger-120"></i>
                                                    </span>
                                                </a>
                                            </li>

                                            <li>
                                                <a href="#" class="tooltip-success" data-rel="tooltip" title="Edit">
                                                    <span class="green">
                                                        <i class="ace-icon fa fa-pencil-square-o bigger-120"></i>
                                                    </span>
                                                </a>
                                            </li>

                                            <li>
                                                <a href="#" class="tooltip-error" data-rel="tooltip" title="Delete">
                                                    <span class="red">
                                                        <i class="ace-icon fa fa-trash-o bigger-120"></i>
                                                    </span>
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </display:column>
                        </display:table>
                    </div><!-- /.span -->
                </div><!-- /.row -->
            </div>
        </div><!-- /.main-content -->

        <%@ include file="/common/admin/footer.jsp" %>
    </div> <!-- /.main-container -->

    <div class="modal fade" id="assignmentCustomerModal" role="dialog" style="font-family: Arial, Helvetica, sans-serif;">
        <div class="modal-dialog">

            <!-- Modal content-->
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title">Danh sách nhân viên</h4>
                </div>
                <div class="modal-body">
                    <table id="staffList" class="table table-striped table-bordered table-hover">
                        <thead>
                        <tr>
                            <th class="center">Chọn</th>
                            <th class="center">Tên nhân viên</th>
                        </tr>
                        </thead>
                        <tbody>

                        </tbody>
                    </table>
                    <input type="hidden"  id="customerId">
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-info" id="btnAssignmentCustomer">Giao tòa
                        nhà</button>
                    <button type="button" class="btn btn-default" data-dismiss="modal"> Đóng </button>
                </div>
            </div>
        </div>
    </div>

    <script>
        $('#btnSearchCustomer').click(function (e){
            $('#listForm').submit();
        })

        function assignmentCustomer(customerId){
            $('#customerId').val(customerId);
            assignmentCustomerModalOpen();
            displayStaff(customerId);
        }

        function assignmentCustomerModalOpen(){
            $('#assignmentCustomerModal').modal();
        }

        $('#btn-deleteCustomer').click(function (e){
            e.preventDefault();

            var ids = $('#tableList').find('tbody input[type = checkbox]:checked').map(function (){
                return $(this).val();
            }).get();

            if (ids.length === 0) {
                alert('Vui lòng chọn ít nhất một tòa nhà để xóa.');
                return;
            }

            handleWDeleteCustomer(ids);
            window.location.reload();
        });

        function handleWDeleteCustomer(data) {
            let info = data.length === 1
                ? 'Bạn có chắc chắn muốn xóa tòa nhà đã chọn?'
                : 'Bạn có chắc chắn muốn xóa các tòa nhà đã chọn?';

            if (confirm(info)) {
                $.ajax({
                    type: "DELETE",
                    url: "/api/customer/" + data,
                    success: function (response) {
                        console.log("Delete customer success!");
                        console.log(response);
                    },
                    error: function (xhr, status, error) {
                        console.log("Error!");
                        console.log(xhr.responseText);
                        console.log(status);
                        console.log(error);
                    }
                });
            }
        }

        function deleteCustomer(customerId){
            handleWDeleteCustomer([customerId]);
            window.location.reload();
        }

        function displayStaff(customerId) {
            $.ajax({
                type: "GET",
                url: "/api/customer/" + customerId + "/staffs",
                dataType: "json",
                success: function (res) {
                   var row = '';

                   $.each(res.data, function (index,item) {
                       row += '<tr>';
                       row += '<td class="text-center"><input type="checkbox" value=' + item.staffId + ' id = "checkbox_' + item.staffId + '" class="check-box-element"' + item.checked +'/></td>';
                       row += '<td class = "text-center">' + item.fullName + '</td>';
                       row += '</tr>';
                   });

                   $('#staffList tbody').html(row);
                },
                error: function (res) {
                   console.log(res);
                }
            });
        }

        $('#btnAssignmentCustomer').click(function (e) {
           e.preventDefault();

           var data = {};

           data['customerId'] = $('#customerId').val();

           data['staffId'] = $('#staffList').find('tbody input[type = checkbox]:checked').map(function () {
               return $(this).val();
           }).get();

           if (data['staffId'].length > 0) {
               handleUpdateAssignCustomer(data);
               $('#assignmentCustomerModal').modal('hide');
               alert("Giao khách hàng thành công!");
           } else {
               alert("Vui lòng chọn ít nhất một nhân viên để giao khách hàng.")
           }
        });

        function handleUpdateAssignCustomer(data) {
            $.ajax({
                type: "POST",
                url: "/api/customer/assignment",
                data: JSON.stringify(data),
                contentType: "application/json",
                success:function (response) {
                    console.info("Giao thành công");
                },
                error:function (response) {
                    console.info("Giao khách hàng không thành công!")
                    window.location.href = "/admin/customer-list?message=assign_error";
                }
            });
        }

        // Check all checkbox buildings
        $('#checkAll').change(function () {
            var isChecked = $(this).prop('checked');

            $('#tableList tbody input[type="checkbox"]').prop('checked', isChecked);
        });
    </script>

    <script src="<c:url value='/admin/assets/js/bootstrap.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace-elements.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace.min.js'/>"></script>
</body>
</html>