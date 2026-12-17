<%--
  Created by IntelliJ IDEA.
  User: Admin
  Date: 12/11/2026
  Time: 12:33 PM
  To change this template use File | Settings | File Templates.
--%>

<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Thông tin khách hàng</title>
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
                            <a href="<c:url value="/admin/home"/>">Trang chủ</a>
                        </li>
                        <c:if test="${empty customerEdit.id}">
                            <li class="active">Thêm khách hàng</li>
                        </c:if>
                        <c:if test="${not empty customerEdit.id}">
                            <li class="active">Chỉnh sửa thông tin khách hàng</li>
                        </c:if>
                    </ul><!-- /.breadcrumb -->
                </div> <!-- /.breadcrumbs -->

                <div class="page-content">
                    <div class="ace-settings-container" id="ace-settings-container">
                    </div><!-- /.ace-settings-container -->

                    <div class="page-header">
                        <h1 style="font-family: Arial, Helvetica, sans-serif;">
                            <c:if test="${empty customerEdit.id}">
                                Thêm khách hàng
                            </c:if>
                            <c:if test="${not empty customerEdit.id}">
                                Chỉnh sửa thông tin khách hàng
                            </c:if>

                            <small>
                                <i class="ace-icon fa fa-angle-double-right"></i>
                                overview &amp; stats
                            </small>
                        </h1>
                    </div><!-- /.page-header -->

                    <form:form modelAttribute="customerEdit" action="/admin/customer-edit" id="customerForm" method="POST">
                        <div class="row" style="font-family:'Times New Roman', Times, serif ">
                            <div class="col-xs-12">
                                <form class="form-horizontal" id="form-edit">
                                    <div class="form-group row">
                                        <label class="col-sm-3" for=""> Tên khách hàng </label>
                                        <div class="col-sm-9">
                                                <%--                                <input type="text" name="" id="name" name="name" class="form-control">--%>
                                            <form:input path="fullName" cssClass="form-control"/>
                                        </div>
                                    </div>

                                    <div class="form-group row">
                                        <label class="col-sm-3" for=""> Số điện thoại </label>
                                        <div class="col-sm-9">
                                                <%--                                <input type="text" name="" id="" class="form-control">--%>
                                            <form:input path="phone" cssClass="form-control"/>
                                        </div>
                                    </div>

                                    <div class="form-group row">
                                        <label class="col-sm-3" for=""> Email </label>
                                        <div class="col-sm-9">
                                                <%--                                <input type="text" name="" id="" class="form-control">--%>
                                            <form:input path="email" cssClass="form-control"/>
                                        </div>
                                    </div>

                                    <div class="form-group row">
                                        <label class="col-sm-3" for=""> Tên công ty </label>
                                        <div class="col-sm-9">
                                                <%--                                <input type="text" name="" id="" class="form-control">--%>
                                            <form:input path="companyName" cssClass="form-control"/>
                                        </div>
                                    </div>

                                    <div class="form-group row">
                                        <label class="col-sm-3" for=""> Nhu cầu </label>
                                        <div class="col-sm-9">
                                                <%--                                <input type="number" name="numberOfBasement" id="numberOfBasement" class="form-control">--%>
                                            <form:input path="demand" cssClass="form-control"/>
                                        </div>
                                    </div>

                                    <div class="form-group row">
                                        <label for="" class="col-sm-3"> Ghi chú </label>
                                        <div class="col-sm-3">
                                                <%--                                                            <select name="district" id="district" class="form-control">--%>
                                                <%--                                                                <option value="">--Chọn Quận--</option>--%>
                                                <%--                                                                <option value="1"> Quận 1 </option>--%>
                                                <%--                                                                <option value="2"> Quận Bình Thạnh </option>--%>
                                                <%--                                                            </select>--%>
                                            <form:select path="status" cssClass="form-control">
                                                <form:option value="" label="--- Chọn tình trạng ---"/>
                                                <form:options items="${statusCode}"/>
                                            </form:select>
                                        </div>
                                    </div>

                                    <div class="form-group row">
                                        <label for="" class="col-sm-3"></label>
                                        <div class="col-sm-9">
                                            <c:if test="${empty customerEdit.id}">
                                                <button class="btn btn-info" type="button" id="btnAddCustomer">
                                                    Thêm khách hàng
                                                </button>
                                                <button class="btn btn-warning" id="cancelBtn" type="button">
                                                    Hủy thao tác
                                                </button>
                                            </c:if>

                                            <c:if test="${not empty customerEdit.id}">
                                                <button class="btn btn-info" type="button" id="btnAddCustomer">
                                                    Cập nhật khách hàng
                                                </button>
                                                <button class="btn btn-warning" id="cancelBtn" type="button">
                                                    Hủy thao tác
                                                </button>
                                            </c:if>
                                        </div>
                                    </div>

                                    <form:hidden path="id" id="customerId"/>
                                </form>
                            </div>
                        </div>
                    </form:form>
                    <!-- Danh sách tòa nhà -->
                </div><!-- /.page-content -->
            </div> <!-- main-content-inner -->

<%--            <c:forEach var="item" items="${transactionType}">--%>
<%--                <div class="col-xs-12">--%>
<%--                    <div class="col-sm-12">--%>
<%--                        <h3 class="header smaller lighter blue">${item.value}</h3>--%>
<%--                        <button class="btn btn-lg btn-primary" onclick="transactionType('${item.key}',${customerEdit.id})">--%>
<%--                            <i class="orange ace-icon fa fa-location-arrow bigger-130">--%>
<%--                            </i>Add--%>
<%--                        </button>--%>
<%--                    </div>--%>
<%--                    <div class="col-xs-12">--%>
<%--                        <table class="table table striped table-bordered table-nover">--%>
<%--                            <thead>--%>
<%--                            <tr>--%>
<%--                                <th>Ngày tạo</th>--%>
<%--                                <th>Người tạo</th>--%>
<%--                                <th>Ngày sửa</th>--%>
<%--                                <th>Người sửa</th>--%>
<%--                                <th>Chi tiết giao dịch</th>--%>
<%--                                <th>Thao tác</th>--%>
<%--                            </tr>--%>
<%--                            </thead>--%>
<%--        --%>
<%--                    <c:if test="${item.key=='CSKH'}">--%>
<%--                        <c:forEach var="list" items="${CSKHList}">--%>
<%--                            <tbody>--%>
<%--                            <tr>--%>
<%--                                <td>${list.createdDate}</td>--%>
<%--                                <td>${list.createdBy}</td>--%>
<%--                                <td>${list.modifiedDate.toString()}</td>--%>
<%--                                <td>${list.modifiedBy}</td>--%>
<%--                                <td>${list.detail}</td>--%>
<%--                                <td>--%>
<%--                                    <div class="hidden-sm hidden-xs btn-group">--%>
<%--                                        <button class="btn btn-xs btn-primary" title="Sửa chi tiết giao dịch"--%>
<%--                                                onclick="showFormUpdate(${list.id},'${item.key}')">--%>
<%--        &lt;%&ndash;                                    <i class="ace-icon fa fa-trash-o bigger-120"></i>&ndash;%&gt;--%>
<%--                                                <i class="bi bi-pencil-square bigger-120"></i>--%>
<%--                                        </button>--%>
<%--                                    </div>--%>
<%--                                </td>--%>
<%--                            </tr>--%>
<%--                            </tbody>--%>
<%--                        </c:forEach>--%>
<%--                    </c:if>--%>
<%--                        </table>--%>
<%--                    </div>--%>
<%--        --%>
<%--                    <c:if test="${item.key=='DDX'}">--%>
<%--                        <c:forEach var="list" items="${DDXList}">--%>
<%--                    <div class="col-xs-12">--%>
<%--                            <table class="table table striped table-bordered table-nover">--%>
<%--                                <thead>--%>
<%--                                <tr>--%>
<%--                                    <th>Ngày tạo</th>--%>
<%--                                    <th>Người tạo</th>--%>
<%--                                    <th>Ngày sửa</th>--%>
<%--                                    <th>Người sửa</th>--%>
<%--                                    <th>Chi tiết giao dịch</th>--%>
<%--                                    <th>Thao tác</th>--%>
<%--                                </tr>--%>
<%--                                </thead>--%>
<%--        --%>
<%--        &lt;%&ndash;                        <c:if test="${item.key=='DDX'}">&ndash;%&gt;--%>
<%--        &lt;%&ndash;                        <c:forEach var="list" items="${DDXList}">&ndash;%&gt;--%>
<%--                                <tbody>--%>
<%--                                <tr>--%>
<%--                                    <td>${list.createdDate.toString()}</td>--%>
<%--                                    <td>${list.createdBy}</td>--%>
<%--                                    <td>${list.detail}</td>--%>
<%--                                    <td>${list.modifiedDate.toString()}</td>--%>
<%--                                    <td>${list.modifiedBy}</td>--%>
<%--                                    <td>--%>
<%--                                        <div class="hidden-sm hidden-xs btn-group">--%>
<%--                                            <button class="btn btn-xs btn-primary" title="Sửa chi tiết giao dịch"--%>
<%--                                                    onclick="showFormUpdate(${list.id},'${item.key}')">--%>
<%--                                                    &lt;%&ndash;                                    <i class="ace-icon fa fa-trash-o bigger-120"></i>&ndash;%&gt;--%>
<%--                                                <i class="bi bi-pencil-square bigger-120"></i>--%>
<%--                                            </button>--%>
<%--                                        </div>--%>
<%--                                    </td>--%>
<%--                                </tr>--%>
<%--                                </tbody>--%>
<%--                            </table>--%>
<%--                    </div>--%>
<%--                        </c:forEach>--%>
<%--                    </c:if>--%>
<%--                </div>--%>
<%--            </c:forEach>--%>

            <c:forEach var="item" items="${transactionType}">
                <div class="col-xs-12">
                    <div class="col-sm-12">
                        <h3 class="header smaller lighter blue">${item.value}</h3>
                        <button class="btn btn-lg btn-primary" onclick="transactionType('${item.key}', ${customerEdit.id})">
                            <i class="orange ace-icon fa fa-location-arrow bigger-130"></i>
                            Thêm giao dịch
                        </button>
                    </div>

                    <div class="col-xs-12">
                        <table class="table table-striped table-bordered table-nover">
                            <thead style="text-align: center; vertical-align: middle;">
                                <tr>
                                    <th style="text-align: center;">Ngày tạo</th>
                                    <th>Người tạo</th>
                                    <th style="text-align: center;">Ngày sửa</th>
                                    <th>Người sửa</th>
                                    <th>Chi tiết giao dịch</th>
                                    <th style="text-align: center;">Thao tác</th>
                                </tr>
                            </thead>

                            <tbody>
                                <c:forEach var="list" items="${item.key == 'CSKH' ? CSKHList : DDXList}">
                                    <tr>
                                        <td style="text-align: center">${list.createdDate}</td>
                                        <td>${list.createdBy}</td>
                                        <td style="text-align: center;">${list.modifiedDate}</td>
                                        <td>${list.modifiedBy}</td>
                                        <td>${list.note}</td>
                                        <td style="text-align: center; vertical-align: middle;">
                                            <div class="hidden-sm hidden-xs btn-group">
                                                <button class="btn btn-xs btn-primary" title="Sửa chi tiết giao dịch"
                                                        onclick="showFormUpdate(${list.id}, '${item.key}')">
                                                    <svg aria-hidden="true" focusable="false" xmlns="http://www.w3.org/2000/svg" width="16"
                                                        height="16" fill="currentColor" class="bi bi-tools" viewBox="0 0 16 16">
                                                        <path
                                                            d="M1 0 0 1l2.2 3.081a1 1 0 0 0 .815.419h.07a1 1 0 0 1 .708.293l2.675 2.675-2.617 2.654A3.003 3.003 0 0 0 0 13a3 3 0 1 0 5.878-.851l2.654-2.617.968.968-.305.914a1 1 0 0 0 .242 1.023l3.27 3.27a.997.997 0 0 0 1.414 0l1.586-1.586a.997.997 0 0 0 0-1.414l-3.27-3.27a1 1 0 0 0-1.023-.242L10.5 9.5l-.96-.96 2.68-2.643A3.005 3.005 0 0 0 16 3q0-.405-.102-.777l-2.14 2.141L12 4l-.364-1.757L13.777.102a3 3 0 0 0-3.675 3.68L7.462 6.46 4.793 3.793a1 1 0 0 1-.293-.707v-.071a1 1 0 0 0-.419-.814zm9.646 10.646a.5.5 0 0 1 .708 0l2.914 2.915a.5.5 0 0 1-.707.707l-2.915-2.914a.5.5 0 0 1 0-.708M3 11l.471.242.529.026.287.445.445.287.026.529L5 13l-.242.471-.026.529-.445.287-.287.445-.529.026L3 15l-.471-.242L2 14.732l-.287-.445L1.268 14l-.026-.529L1 13l.242-.471.026-.529.445-.287.287-.445.529-.026z">
                                                        </path>
                                                    </svg>
                                                </button>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </c:forEach>
        </div> <!-- /.main-content -->

        <%@ include file="/common/admin/footer.jsp" %>
    </div> <!-- /.main-container -->

    <div class="modal fade" id="transactionTypeModal" role="dialog" style="font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;">
        <div class="modal-dialog">

            <!-- Modal content-->
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title">Nhập giao dịch</h4>
                </div>
                <div class="modal-body">
                    <div class="form-group has-success" id="formSerial">
                        <label for="transactionNote" class="col-xs-12 col-sm-3 control-label no-padding-right">
                            Chi tiết giao dịch
                        </label>
                        <div class="col-xs-12 col-sm-9">
                            <span class="block input-icon input-icon-right">
                                <input type="text"  id="transactionNote" class="width-100">
                            </span>
                        </div>
                    </div>
                    <input type="hidden" id="customerId">
                    <input type="hidden" id="code">
                    <input type="hidden" id="id">
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-info" id="btnAddOrUpdateTransaction">Thêm giao dịch</button>
                    <button type="button" class="btn btn-default" data-dismiss="modal"> Đóng</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        function transactionType(code, customerId) {
            $('#transactionTypeModal').modal();
            $('#customerId').val(customerId);
            $('#code').val(code);
        }

        function showFormUpdate(id, code) {
            $('#transactionTypeModal').modal();
            $('#id').val(id);
            $('#code').val(code);
            loadTransactionDetail(id);
        }

        function loadTransactionDetail(id) {
            $.ajax({
                url:"/api/customer/" + id + "/details",
                type:"GET",
                dataType:"json",
                success: function (res) {
                    let row = '';

                    $.each(res.data, function (index, item) {
                        row+='<input type = text' + ' id = "transactionNote" class = "width-100" value = "' + item + '" />';
                    })

                    $('#formSerial .input-icon').html(row);

                    $('#transactionTypeModal').modal();
                },
                error: function (res) {
                    window.alert("Fail");
                }
            });
        }

        $('#btnAddOrUpdateTransaction').click(function (e) {
            e.preventDefault();

            var data = {};
            var id = $('#id').val();

            data['id'] = id;

            let customerId = $('#customerId').val();

            data['customerId'] = customerId;
            data['code'] = $('#code').val();
            data['note'] = $('#transactionNote').val();

            if (id !== "") {
                // data['id'] = $('#id').val();
                updateTransaction(data, customerId);
                alert("Cập nhật giao dịch thành công!")
            } else {
                addTransaction(data, customerId);
                alert("Thêm giao dịch thành công!")
            }
        })

        function addTransaction(data, customerId) {
            $.ajax({
                type: "POST",
                url: "/api/customer/transaction",
                data: JSON.stringify(data),
                // dataType: "json",
                contentType: "application/json",
                success: function (response) {
                    window.location.href = "/admin/customer-edit-" + customerId;
                },
                error: function (response){
                    console.log(response);
                }
            });
        }

        function updateTransaction(data, id) {
            $.ajax({
                type:"PUT",
                url: "/api/customer/transaction",
                data: JSON.stringify(data),
                contentType: "application/json",
                success: function (response) {
                    window.location.href = "/admin/customer-edit-" + id;
                },
                error: function (response) {
                    console.log(response);
                }
            });
        }

        $('#btnAddCustomer').click(function (e) {
            var data = {};
            var formData = $('#customerForm').serializeArray();

            $.each(formData, function (i, it) {
                data[it.name] = it.value;
            });

            if ($('#customerId').val() !== "") {
                updateCustomer(data, $('#customerId').val());
                alert("Cập nhật khách hàng thành công!");
            } else {
                addCustomer(data);
                alert("Thêm khách hàng thành công!");
            }
        });

        function addCustomer(data) {
            $.ajax({
                type: "POST",
                url: "/api/customer",
                data: JSON.stringify(data),
                contentType: "application/json",
                success: function (response) {
                    console.log(response);
                    console.log("Add customer success!");
                },
                error: function (response) {
                    console.log(response);
                    console.log("Add customer fail!");
                }
            })
        }

        function updateCustomer(data, id) {
            $.ajax({
                type: "PUT",
                url: "/api/customer/" + id,
                data: JSON.stringify(data),
                contentType: "application/json",
                success: function (response) {
                    console.log(response);
                    console.log("Update customer success!");
                },
                error: function (response) {
                    console.log(response);
                    console.log("Update customer fail!");
                }
            });
        }

        $('#cancelBtn').click(function (e) {
            e.preventDefault();

            window.location.href = "/admin/customer-list";
        })
    </script>

    <script src="<c:url value='/admin/assets/js/bootstrap.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace-elements.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace.min.js'/>"></script>
</body>
</html>
