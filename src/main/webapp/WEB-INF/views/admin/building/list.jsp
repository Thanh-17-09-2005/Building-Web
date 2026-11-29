<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ include file="/common/taglib.jsp" %>

<c:url var="buildingListURL" value="/admin/building-list"/>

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
                                        <form:form id="listForm" modelAttribute="modelSearch" action="${buildingListURL}" method="GET">
                                            <div class="row">
                                                <div class="form-group">
                                                    <div class="col-xs-12">
                                                        <div class="col-xs-6">
                                                            <label class="name">Tên tòa nhà</label>
                                                            <!-- <input id="name" type="text" class="form-control" name="name" value="${modelSearch.name}"> -->
                                                            <form:input class="form-control" path="name"/>
                                                        </div>
                                                        <div class="col-xs-6">
                                                            <label class="name">Diện tích sàn</label>
                                                            <!-- <input type="number" class="form-control" name="floorArea" value=""> -->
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
                                                                <form:option value="QUAN_1">Quận 1</form:option>
                                                                <form:option value="QUAN_2">Quận 2</form:option>
                                                                <form:option value="QUAN_3">Quận 3</form:option>
                                                                <form:option value="QUAN_4">Quận 4</form:option>
                                                            </form:select>
                                                        </div>
                                                        <div class="col-xs-5">
                                                            <label class="name">Phường</label>
                                                            <!-- <input type="text" class="form-control" name="ward" value="${modelSearch.ward}"> -->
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
                                                            <!-- <input type="number" class="form-control" name="numberOfBasement" value="${modelSearch.numberOfBasement}"> -->
                                                            <form:input class="form-control" path="numberOfBasement"/>
                                                        </div>
                                                        <div class="col-xs-4">
                                                            <label class="name">Hướng</label>
                                                            <!-- <input type="text" class="form-control" name="direction" value="${modelSearch.direction}"> -->
                                                            <form:input class="form-control" path="direction"/>
                                                        </div>
                                                        <div class="col-xs-4">
                                                            <label class="name">Hạng</label>
                                                            <!-- <input type="number" class="form-control" name="level" value="${modelSearch.level}"> -->
                                                            <form:input class="form-control" path="level"/>
                                                        </div>
                                                    </div>
                                                </div>
        
                                                <div class="form-group">
                                                    <div class="col-xs-12">
                                                        <div class="col-xs-3">
                                                            <label class="name">Diện tích từ</label>
                                                            <!-- <input type="number" class="form-control" name="areaFrom" value="${modelSearch.areaFrom}"> -->
                                                            <form:input class="form-control" path="areaFrom"/>
                                                        </div>
                                                        <div class="col-xs-3">
                                                            <label class="name">Diện tích đến</label>
                                                            <!-- <input type="number" class="form-control" name="areaTo" value="${modelSearch.areaTo}"> -->
                                                            <form:input class="form-control" path="areaTo"/>
                                                        </div>
                                                        <div class="col-xs-3">
                                                            <label class="name">Giá thuê từ</label>
                                                            <!-- <input type="number" class="form-control" name="rentPriceFrom" value="${modelSearch.rentPriceFrom}"> -->
                                                            <form:input class="form-control" path="rentPriceFrom"/>
                                                        </div>
                                                        <div class="col-xs-3">
                                                            <label class="name">Giá thuê đến</label>
                                                            <!-- <input type="number" class="form-control" name="rentPriceTo" value="${modelSearch.rentPriceTo}"> -->
                                                            <form:input class="form-control" path="rentPriceTo"/>
                                                        </div>
                                                    </div>
                                                </div>
        
                                                <div class="form-group">
                                                    <div class="col-xs-12">
                                                        <div class="col-xs-5">
                                                            <label class="name">Tên quản lý</label>
                                                            <!-- <input type="text" class="form-control" name="managerName" value="${modelSearch.managerName}"> -->
                                                            <form:input class="form-control" path="managerName"/>
                                                        </div>
                                                        <div class="col-xs-5">
                                                            <label class="name">Điện thoại quản lý</label>
                                                            <!-- <input type="text" class="form-control" name="managerPhone" value="${modelSearch.managerPhone}"> -->
                                                            <form:input class="form-control" path="managerPhone"/>
                                                        </div>
                                                        <div class="col-xs-2">
                                                            <label class="name">Nhân viên</label>
                                                            <form:select class="form-control" path="staffId">
                                                                <form:option value="">----Chọn nhân viên----</form:option>
                                                                <form:option value="1">Mai Đình Thành</form:option>
                                                                <form:option value="2">Mai Đình Ninh</form:option>
                                                                <form:option value="3">Hoàng thị Luyên</form:option>
                                                            </form:select>
                                                        </div>
                                                    </div>
                                                </div>
        
                                                <div class="form-group">
                                                    <div class="col-xs-12">
                                                        <div class="col-xs-6">
                                                            <label class="checkbox-inline">
                                                                <input type="checkbox" name="typeCode" value="noi-that">Nội thất
                                                            </label>
                                                            <label class="checkbox-inline">
                                                                <input type="checkbox" name="typeCode" value="nguyen-can">Nguyên căn
                                                            </label>
                                                            <label class="checkbox-inline">
                                                                <input type="checkbox" name="typeCode" value="tang-tret">Tầng trệt
                                                            </label>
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
                                    <button class="btn btn-success" title="Thêm tòa nhà">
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
                                
                                <button class="btn btn-danger" title="Xóa tất cả tòa nhà">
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
                            </div>
                        </div>
                    </div> <!-- /.row -->
    
                    <!-- Bảng danh sách tòa nhà -->
                    <div class="row">
                        <div class="col-xs-12">
                            <table id="simple-table" style="margin: 3em 0;"
                                class="table table-striped table-bordered table-hover">
                                <thead>
                                    <tr>
                                        <th class="center">
                                            <label class="pos-rel">
                                                <input type="checkbox" class="ace">
                                                <span class="lbl"></span>
                                            </label>
                                        </th>
                                        <th class="text-center">Tên tòa nhà</th>
                                        <th class="text-center">Địa chỉ</th>
                                        <th class="text-center">Số tầng hầm</th>
                                        <th class="text-center">Tên quản lý</th>
                                        <th class="text-center">Điện thoại quản lý</th>
                                        <th class="text-center">Diện tích sàn</th>
                                        <th class="text-center">Diện tích trống</th>
                                        <th class="text-center">Diện tích thuê</th>
                                        <th class="text-center">Giá thuê</th>
                                        <th class="text-center">Phí dịch vụ</th>
                                        <th class="text-center">Phí môi giới</th>
                                        <th class="text-center">Thao tác</th>
                                    </tr>
                                </thead>
    
                                <tbody>
                                    <tr>
                                        <td class="center">
                                            <label class="pos-rel">
                                                <input type="checkbox" class="ace">
                                                <span class="lbl"></span>
                                            </label>
                                        </td>
    
                                        <td>Royal City Tower</td>
                                        <td>Đường Nguyễn Trãi, Phường Nhân Chính, Quận Thanh Xuân</td>
                                        <td class="text-center">4</td>
                                        <td class="text-center">Mai Đình Thành</td>
                                        <td class="text-center">0565701208</td>
                                        <td class="text-center">null</td>
                                        <td class="text-center">null</td>
                                        <td class="text-center">100, 200, 500</td>
                                        <td class="text-center">15m^2</td>
                                        <td class="text-center">null</td>
                                        <td class="text-center">null</td>
    
                                        <td class="text-center">
                                            <div class="hidden-sm hidden-xs btn-group">
                                                <button class="btn btn-xs btn-success" title="Giao tòa nhà"
                                                    onclick="assignmentBuilding(1)">
                                                    <i class="ace-icon glyphicon glyphicon-list"></i>
                                                </button>
    
                                                <a href="<c:url value='/admin/building-edit'/>">
                                                    <button class="btn btn-xs btn-info" title="Sửa tòa nhà">
                                                        <i class="ace-icon fa fa-pencil bigger-120"></i>
                                                    </button>
                                                </a>
    
                                                <button class="btn btn-xs btn-danger" title="Xóa tòa nhà">
                                                    <i class="ace-icon fa fa-trash-o bigger-120"></i>
                                                </button>
                                            </div>
                                        </td>
                                    </tr>
    
                                    <tr>
                                        <td class="center">
                                            <label class="pos-rel">
                                                <input type="checkbox" class="ace">
                                                <span class="lbl"></span>
                                            </label>
                                        </td>
    
                                        <td>Hồ Gươm Plaza</td>
                                        <td>Đường Trần Phú, Phường Mộ Lao, Quận Hà Đông</td>
                                        <td class="text-center">2</td>
                                        <td class="text-center">Mai Đình Công</td>
                                        <td class="text-center">0353063228</td>
                                        <td class="text-center">null</td>
                                        <td class="text-center">null</td>
                                        <td class="text-center">300, 400, 250</td>
                                        <td class="text-center">20m^2</td>
                                        <td class="text-center">null</td>
                                        <td class="text-center">null</td>
    
                                        <td class="text-center">
                                            <div class="hidden-sm hidden-xs btn-group">
                                                <button class="btn btn-xs btn-success" title="Giao tòa nhà"
                                                    onclick="assignmentBuilding(2)">
                                                    <i class="ace-icon glyphicon glyphicon-list"></i>
                                                </button>
    
                                                <button class="btn btn-xs btn-info" title="Sửa tòa nhà">
                                                    <i class="ace-icon fa fa-pencil bigger-120"></i>
                                                </button>
    
                                                <button class="btn btn-xs btn-danger" title="Xóa tòa nhà">
                                                    <i class="ace-icon fa fa-trash-o bigger-120"></i>
                                                </button>
                                            </div>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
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
                            <tr>
                                <td class="center">
                                    <input type="checkbox" id="checkbox-1" value="1">
                                </td>
                                <td class="center">Mai Đình Ninh</td>
                            </tr>
                            <tr>
                                <td class="center">
                                    <input type="checkbox" id="checkbox-2" value="2">
                                </td> 
                                <td class="center">Hoàng Thị Luyên</td>
                            </tr>
                        </tbody>
                    </table>

                    <input type="hidden" id="buildingId" name="buildingId" value="1">
                <div class="modal-footer">
                    <button type="button" class="btn btn-default" id="btn-assignmentBuilding">Giao tòa nhà</button>
                    <button type="button" class="btn btn-default" data-dismiss="modal">Hủy</button>
                </div>
            </div>
    
        </div>
    </div>

    <script>
			function assignmentBuilding(buildingId) {
				$('#assignmentBuildingModal').modal();
			}

			$('#btn-assignmentBuilding').click(function(e) {
				e.preventDefault();

				var data = {};
				data['buildingId'] = $('#buildingId').val();

				var staffs = $('#staffList').find('tbody input[type = checkbox]:checked').map(function() {
					return $(this).val();
				}).get();

				data['staffs'] = staffs;
			});

            $('#btn-searchBuilding').click(function (e) {
                e.preventDefault;

                $('#listForm').submit()
            });
		</script>

    <script src="<c:url value='/admin/assets/js/bootstrap.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace-elements.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace.min.js'/>"></script>
</body>
</html>