<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ include file="/common/taglib.jsp" %>

<c:url var="buildingListURL" value="/admin/building-list"/>
<c:url var="buildingAPI" value="/api/building"/>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Danh sách tòa nhà</title>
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
                        try { ace.settings.check('breadcrumbs', 'fixed') } catch (e) { }
                    </script>
    
                    <ul class="breadcrumb">
                        <li>
                            <i class="ace-icon fa fa-home home-icon"></i>
                            <a href="<c:url value='/admin/home'/>">
                                    <%--<spring:message code="label.home"/>--%>
                                Trang chủ
                            </a>
                        </li>
                        <li class="active">Quản lý tòa nhà</li>
                    </ul><!-- /.breadcrumb -->
                </div>
    
                <div class="page-content" style="font-family: Arial, Helvetica, sans-serif;">
                    <div class="page-header">
                        <h1 style="font-family: Arial, Helvetica, sans-serif;">
                            Danh sách tòa nhà
                            <small>
                                <i class="ace-icon fa fa-angle-double-right"></i>
                                overview &amp; stats
                            </small>
                        </h1>
                    </div><!-- /.page-header -->
    
                    <div class="row">
                        <div class="col-xs-12">
                            <div class="widget-box ui-sortable-handle">
                                <div class="widget-header">
                                    <h5 class="widget-title">Tìm kiếm</h5>
    
                                    <div class="widget-toolbar">
                                        <a href="#" data-action="collapse">
                                            <i class="ace-icon fa fa-chevron-up"></i>
                                        </a>
                                    </div>
                                </div>
    
                                <div class="widget-body">
                                    <div class="widget-main">
                                        <form:form id="listForm" modelAttribute="buildingSearch" action="${buildingListURL}" method="GET">
                                            <div class="row">
                                                <div class="form-group">
                                                    <div class="col-xs-12">
                                                        <div class="col-xs-6">
                                                            <label class="name">Tên tòa nhà</label>
                                                            <!-- <input id="name" type="text" class="form-control" name="name" value="${buildingSearch.name}"> -->
                                                            <form:input class="form-control" path="name"/>
                                                        </div>
                                                        <div class="col-xs-6">
                                                            <label class="name">Diện tích sàn</label>
                                                            <!-- <input type="number" class="form-control" name="floorArea" value="${buildingSearch.floorArea}"> -->
                                                            <form:input class="form-control" path="floorArea"/>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="form-group">
                                                    <div class="col-xs-12">
                                                        <div class="col-xs-2">
                                                            <label class="name">Quận</label>
                                                            <form:select class="form-control" path="district">
                                                                <form:option value="">----Chọn quận----</form:option>
                                                                <form:options items="${districts}"/>
                                                            </form:select>
                                                        </div>
                                                        <div class="col-xs-5">
                                                            <label class="name">Phường</label>
                                                            <!-- <input type="text" class="form-control" name="ward" value="${buildingSearch.ward}"> -->
                                                            <form:input class="form-control" path="ward"/>
                                                        </div>
                                                        <div class="col-xs-5">
                                                            <label class="name">Đường</label>
                                                            <!-- <input type="number" class="form-control" name="street" value=""> -->
                                                            <form:input class="form-control" path="street"/>
                                                        </div>
                                                    </div>
                                                </div>
        
                                                <div class="form-group">
                                                    <div class="col-xs-12">
                                                        <div class="col-xs-4">
                                                            <label class="name">Số tầng hầm</label>
                                                            <!-- <input type="number" class="form-control" name="numberOfBasement" value="${buildingSearch.numberOfBasement}"> -->
                                                            <form:input class="form-control" path="numberOfBasement"/>
                                                        </div>
                                                        <div class="col-xs-4">
                                                            <label class="name">Hướng</label>
                                                            <!-- <input type="text" class="form-control" name="direction" value="${buildingSearch.direction}"> -->
                                                            <form:input class="form-control" path="direction"/>
                                                        </div>
                                                        <div class="col-xs-4">
                                                            <label class="name">Hạng</label>
                                                            <!-- <input type="number" class="form-control" name="level" value="${buildingSearch.level}"> -->
                                                            <form:input class="form-control" path="level"/>
                                                        </div>
                                                    </div>
                                                </div>
        
                                                <div class="form-group">
                                                    <div class="col-xs-12">
                                                        <div class="col-xs-3">
                                                            <label class="name">Diện tích từ</label>
                                                            <!-- <input type="number" class="form-control" name="areaFrom" value="${buildingSearch.rentAreaFrom}"> -->
                                                            <form:input class="form-control" path="rentAreaFrom"/>
                                                        </div>
                                                        <div class="col-xs-3">
                                                            <label class="name">Diện tích đến</label>
                                                            <!-- <input type="number" class="form-control" name="areaTo" value="${buildingSearch.rentAreaTo}"> -->
                                                            <form:input class="form-control" path="rentAreaTo"/>
                                                        </div>
                                                        <div class="col-xs-3">
                                                            <label class="name">Giá thuê từ</label>
                                                            <!-- <input type="number" class="form-control" name="rentPriceFrom" value="${buildingSearch.rentPriceFrom}"> -->
                                                            <form:input class="form-control" path="rentPriceFrom"/>
                                                        </div>
                                                        <div class="col-xs-3">
                                                            <label class="name">Giá thuê đến</label>
                                                            <!-- <input type="number" class="form-control" name="rentPriceTo" value="${buildingSearch.rentPriceTo}"> -->
                                                            <form:input class="form-control" path="rentPriceTo"/>
                                                        </div>
                                                    </div>
                                                </div>
        
                                                <div class="form-group">
                                                    <div class="col-xs-12">
                                                        <div class="col-xs-5">
                                                            <label class="name">Tên quản lý</label>
                                                            <!-- <input type="text" class="form-control" name="managerName" value="${buildingSearch.managerName}"> -->
                                                            <form:input class="form-control" path="managerName"/>
                                                        </div>
                                                        <div class="col-xs-5">
                                                            <label class="name">Điện thoại quản lý</label>
                                                            <!-- <input type="text" class="form-control" name="managerPhone" value="${buildingSearch.managerPhone}"> -->
                                                            <form:input class="form-control" path="managerPhone"/>
                                                        </div>
                                                        <div class="col-xs-2">
                                                            <security:authorize access="hasRole('MANAGER')">
                                                                <label class="name">Nhân viên</label>
                                                                <form:select class="form-control" path="staffId">
                                                                    <form:option value="">----Chọn nhân viên----</form:option>
                                                                    <form:options items="${staffs}"/>
                                                                </form:select>
                                                            </security:authorize>
                                                        </div>
                                                    </div>
                                                </div>
        
                                                <div class="form-group">
                                                    <div class="col-xs-12">
                                                        <div class="col-xs-6 checkbox-group">
                                                            <form:checkboxes items="${typeCodes}" path="typeCode"/>
                                                        </div>
                                                    </div>
                                                </div>
        
                                                <div class="form-group">
                                                    <div class="col-xs-12">
                                                        <div class="col-xs-12 text-right">
                                                            <button class="btn btn-xs btn-info" type="button" id="btn-searchBuilding">
                                                                <svg aria-hidden="true" focusable="false"
                                                                    xmlns="http://www.w3.org/2000/svg" width="16" height="16"
                                                                    fill="currentColor" class="bi bi-search"
                                                                    viewBox="0 0 16 16">
                                                                    <path
                                                                        d="M11.742 10.344a6.5 6.5 0 1 0-1.397 1.398h-.001q.044.06.098.115l3.85 3.85a1 1 0 0 0 1.415-1.414l-3.85-3.85a1 1 0 0 0-.115-.1zM12 6.5a5.5 5.5 0 1 1-11 0 5.5 5.5 0 0 1 11 0">
                                                                    </path>
                                                                </svg>
                                                                Tìm kiếm
                                                            </button>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </form:form>
                                    </div>
                                </div>
                            </div>
    
                            <div class="text-right">
                                <a href="<c:url value='/admin/building-edit'/>">
                                    <button class="btn btn-white btn-success btn-bold" title="Thêm tòa nhà">
                                        <svg aria-hidden="true" focusable="false" xmlns="http://www.w3.org/2000/svg" width="16"
                                            height="16" fill="currentColor" class="bi bi-building-add" viewBox="0 0 16 16">
                                            <path
                                                d="M12.5 16a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7m.5-5v1h1a.5.5 0 0 1 0 1h-1v1a.5.5 0 0 1-1 0v-1h-1a.5.5 0 0 1 0-1h1v-1a.5.5 0 0 1 1 0">
                                            </path>
                                            <path
                                                d="M2 1a1 1 0 0 1 1-1h10a1 1 0 0 1 1 1v6.5a.5.5 0 0 1-1 0V1H3v14h3v-2.5a.5.5 0 0 1 .5-.5H8v4H3a1 1 0 0 1-1-1z">
                                            </path>
                                            <path
                                                d="M4.5 2a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5z">
                                            </path>
                                        </svg>
                                    </button>
                                </a>

                                <security:authorize access="hasRole('MANAGER')">
                                    <button class="btn btn-white btn-danger btn-bold" title="Xóa tất cả tòa nhà" id="btn-deleteAllBuilding">
                                        <svg aria-hidden="true" focusable="false" xmlns="http://www.w3.org/2000/svg" width="16"
                                            height="16" fill="currentColor" class="bi bi-building-dash" viewBox="0 0 16 16">
                                            <path
                                                d="M12.5 16a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7M11 12h3a.5.5 0 0 1 0 1h-3a.5.5 0 0 1 0-1">
                                            </path>
                                            <path
                                                d="M2 1a1 1 0 0 1 1-1h10a1 1 0 0 1 1 1v6.5a.5.5 0 0 1-1 0V1H3v14h3v-2.5a.5.5 0 0 1 .5-.5H8v4H3a1 1 0 0 1-1-1z">
                                            </path>
                                            <path
                                                d="M4.5 2a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5z">
                                            </path>
                                        </svg>
                                    </button>
                                </security:authorize>
                            </div>
                        </div>
                    </div> <!-- /.row -->
    
                    <!-- Bảng danh sách tòa nhà -->
                    <div class="row">
                        <div class="col-xs-12">
                            <display:table name="buildingSearch.listResult" requestURI="${buildingListURL}" size="${buildingSearch.totalItems}"
                                           pagesize="${buildingSearch.maxPageItems}"
                                           id="tableList" cellspacing="0" cellpadding="0" partialList="true" export="false" sort="external"
                                           defaultsort="3" defaultorder="ascending"
                                           class="table table-striped table-bordered table-hover"
                                           style="margin: 3em 0;">

                                <security:authorize access="hasRole('MANAGER')">
                                    <display:column title="
                                            <label class='pos-rel'>
                                                <input type='checkbox' id='checkAll' name='checkList' class='ace'/>
                                                <span class='lbl'></span>
                                            </label>" class="center">
                                        <label class="pos-rel">
                                            <input type="checkbox" value="${tableList.id}" name="checkList" class="ace"/>
                                            <span class="lbl"></span>
                                        </label>
                                    </display:column>
                                </security:authorize>

                                <display:column headerClass="text-center" property="name" title="Tên tòa nhà"/>
                                <display:column headerClass="text-center" property="address" title="Địa chỉ"/>
                                <display:column headerClass="text-center" class="center" property="numberOfBasement" title="Số tầng hầm" />
                                <display:column headerClass="text-center" property="managerName" title="Tên quản lý" />
                                <display:column headerClass="text-center" class="center" property="managerPhone" title="Điện thoại quản lý" />
                                <display:column headerClass="text-center" class="center" property="floorArea" title="Diện tích sàn" />
                                <display:column headerClass="text-center" class="center" property="emptyArea" title="Diện tích trống"/>
                                <display:column headerClass="text-center" class="center" property="rentArea" title="Diện tích thuê"/>
                                <display:column headerClass="text-center" class="center" property="rentPrice" title="Giá thuê"/>
                                <display:column headerClass="text-center" class="center" property="serviceFee" title="Phí dịch vụ" />
                                <display:column headerClass="text-center" class="center" property="brokerageFee" title="Phí môi giới" />

                                <display:column headerClass="text-center" class="center" title="Thao tác">
                                    <div class="hidden-sm hidden-xs btn-group">
                                        <security:authorize access="hasRole('MANAGER')">
                                            <button class="btn btn-xs btn-success" title="Giao toà nhà"
                                                    onclick="assignmentBuilding(${tableList.id})">
                                                <i class="ace-icon glyphicon glyphicon-list bigger-120"></i>
                                            </button>
                                        </security:authorize>

                                        <a class="btn btn-xs btn-info" title="Sửa tòa nhà"
                                           href="<c:url value="/admin/building-edit-${tableList.id}"/>">
                                            <i class="ace-icon fa fa-pencil bigger-120"></i>
                                        </a>

                                        <security:authorize access="hasRole('MANAGER')">
                                            <button class="btn btn-xs btn-danger" onclick="deleteOneBuilding(${tableList.id})" title="Xóa tòa nhà">
                                                <i class="ace-icon fa fa-trash-o bigger-120"></i>
                                            </button>
                                        </security:authorize>
                                    </div>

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
                    </div> <!-- ./row -->
                </div><!-- /.page-content -->
            </div>
        </div><!-- /.main-content -->
    
        <%@ include file="/common/admin/footer.jsp" %>
        <a href="#" id="btn-scroll-up" class="btn-scroll-up btn btn-sm btn-inverse display">
            <i class="ace-icon fa fa-angle-double-up icon-only bigger-110"></i>
        </a>
    </div><!-- /.main-container -->

    <!-- Modal -->
    <div class="modal fade" id="assignmentBuildingModal" role="dialog" style="font-family: Arial, Helvetica, sans-serif;">
        <div class="modal-dialog">
    
            <!-- Modal content-->
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title">Danh sách nhân viên</h4>
                </div>
                <div class="modal-body">
                    <table class="table table-striped table-bordered table-hover" id="staffList">
                        <thead>
                            <tr>
                                <th class="text-center">Chọn</th>
                                <th class="text-center">Họ tên nhân viên</th>
                            </tr>
                        </thead>

                        <tbody>

                        </tbody>
                    </table>

                    <input type="hidden" id="buildingId" name="buildingId" value="">
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-info" id="btn-assignmentBuilding">Giao tòa nhà</button>
                    <button type="button" class="btn btn-danger" data-dismiss="modal">Hủy</button>
                </div>
            </div>
    
        </div>
    </div>

    <%-- Script --%>
    <script>
        $('#btn-searchBuilding').click(function (e) {
            e.preventDefault();

            $('#listForm').submit()
        });

        // Load staff list when click assignment button
        function assignmentBuilding(buildingId) {
            $('#buildingId').val(buildingId);
            $('#assignmentBuildingModal').modal();
            loadStaff(buildingId);
        }

        function loadStaff(buildingId) {
            $.ajax({
                type: "GET",
                url: "${buildingAPI}/" + buildingId + "/staffs",
                dataType: "json",
                success: function (response) {
                    var row = '';

                    $.each(response.data, function (index, item) {
                        row += '<tr>';
                        row += '<td class="center"><input type="checkbox" value=' + item.staffId + ' id="checkbox-' + item.staffId + '" ' + item.checked + '></td>';
                        row += '<td class="center">' + item.fullName + '</td>';
                        row += '</tr>';
                    });

                    $('#staffList tbody').html(row);

                    console.info("Load staff success!");
                },
                error: function (xhr, status, error) {
                    console.log("Error!");
                    console.log(xhr.responseText);
                    console.log(status);
                    console.log(error);
                    window.location.href = "<c:url value='/admin/building-list?message=error'/>"
                }
            });
        }

        // Assign building to employee
        $('#btn-assignmentBuilding').click(function(e) {
            e.preventDefault();

            var data = {};
            data['buildingId'] = $('#buildingId').val();

            data['staffs'] = $('#staffList').find('tbody input[type = checkbox]:checked').map(function() {
                return $(this).val();
            }).get();

            if (data['staffs'].length > 0) {
                assignBuildingToEmployee(data);
                $('#assignmentBuildingModal').modal('hide');
                alert('Giao tòa nhà thành công!');
            } else {
                alert('Vui lòng chọn ít nhất một nhân viên để giao tòa nhà.');
            }
        });

        function assignBuildingToEmployee(data) {
            $.ajax({
                type: "POST",
                url: "${buildingAPI}/assignment",
                data: JSON.stringify(data),
                contentType: "application/json",
                success: function (response) {
                    console.info("Giao thành công!");
                },
                error: function (xhr, status, error) {
                    console.info("Giao tòa nhà không thành công!")
                    console.log(xhr.responseText);
                    console.log(status);
                    console.log(error);
                    window.location.href = "<c:url value='/admin/building-list?message=error'/>"
                }
            });
        }

        // Delete one building
        function deleteOneBuilding(id) {
            var buildingId = [id];
            deleteBuilding(buildingId);
            window.location.reload();
        }

        // Delete all selected buildings
        $('#btn-deleteAllBuilding').click(function(e) {
            e.preventDefault();

            var buildingList = $('#tableList').find('tbody input[type = checkbox]:checked').map(function() {
                return $(this).val();
            }).get();

            if (buildingList.length === 0) {
                alert('Vui lòng chọn ít nhất một tòa nhà để xóa.');
                return;
            }

            deleteBuilding(buildingList);
            window.location.reload();
        });

        // Delete building
        function deleteBuilding(buildingList) {
            let info = buildingList.length === 1
                ? 'Bạn có chắc chắn muốn xóa tòa nhà đã chọn?'
                : 'Bạn có chắc chắn muốn xóa các tòa nhà đã chọn?';

            if (confirm(info)) {
                $.ajax({
                    type: "DELETE",
                    url: "${buildingAPI}/" + buildingList,
                    success: function (response) {
                        console.log("Delete building success!");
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