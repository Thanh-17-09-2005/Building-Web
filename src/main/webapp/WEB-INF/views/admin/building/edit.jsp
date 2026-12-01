<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ include file="/common/taglib.jsp" %>

<c:url var="buildingEditURL" value="/admin/building-edit"/>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Thêm tòa nhà</title>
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
                        try{ace.settings.check('breadcrumbs' , 'fixed')}catch(e){}
                    </script>
                    <form:form modelAttribute="buildingEdit" method="GET"> <!-- + -->
                        <c:if test="${not empty buildingEdit.id}"> <!-- + -->
                            <ul class="breadcrumb">
                                <li>
                                    <i class="ace-icon fa fa-home home-icon"></i>
                                    <a href="<c:url value='/admin/home'/>">
                                            <%--<spring:message code="label.home"/>--%>
                                        Trang chủ
                                    </a>
                                </li>
                                <li class="active">Cập nhật tòa nhà</li>
                            </ul><!-- /.breadcrumb -->
                        </c:if> <!-- + -->
                        <c:if test="${empty buildingEdit.id}"> <!-- + -->
                            <ul class="breadcrumb">
                                <li>
                                    <i class="ace-icon fa fa-home home-icon"></i>
                                    <a href="<c:url value='/admin/home'/>">
                                            <%--<spring:message code="label.home"/>--%>
                                        Trang chủ
                                    </a>
                                </li>
                                <li class="active">Thêm tòa nhà</li>
                            </ul><!-- /.breadcrumb -->
                        </c:if> <!-- + -->
                    </form:form> <!-- + -->
                </div>

                <div class="page-content">
                    <form:form class="page-header" modelAttribute="buildingEdit" method="GET"> <!-- + -->
                        <c:if test="${not empty buildingEdit.id}"> <!-- + -->
                            <h1 style="font-family: Arial, Helvetica, sans-serif;">
                                Cập nhật tòa nhà
                                <small>
                                    <i class="ace-icon fa fa-angle-double-right"></i>
                                    overview &amp; stats
                                </small>
                            </h1>
                        </c:if> <!-- + -->
                        <c:if test="${empty buildingEdit.id}"> <!-- + -->
                            <h1 style="font-family: Arial, Helvetica, sans-serif;">
                                Thêm tòa nhà
                                <small>
                                    <i class="ace-icon fa fa-angle-double-right"></i>
                                    overview &amp; stats
                                </small>
                            </h1>
                        </c:if><!-- + -->
                    </form:form><!-- /.page-header -->

                    <!-- Thêm tòa nhà -->
                    <div class="row" style="font-family: Arial, Helvetica, sans-serif;">
                        <form:form id="listForm" modelAttribute="buildingEdit" action="${buildingEditURL}" method="GET">
                            <div class="col-xs-12">
                                <div class="form-horizontal" id="form-edit">
                                    <div class="form-group">
                                        <label class="col-xs-3">Tên tòa nhà</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="name"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Quận</label>
                                        <div class="col-xs-2">
                                            <form:select class="form-control" path="district">
                                                <form:option value="">----Chọn quận----</form:option>
                                                <form:option value="QUAN_1">Quận 1</form:option>
                                                <form:option value="QUAN_2">Quận 2</form:option>
                                                <form:option value="QUAN_3">Quận 3</form:option>
                                            </form:select>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Phường</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="ward"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Đường</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="street"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Kết cấu</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="structure"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Số tầng hầm</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="numberOfBasement"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Diện tích sàn</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="floorArea"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Hướng</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="direction"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Hạng</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="level"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Diện tích thuê</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="rentArea"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Giá thuê</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="rentPrice"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Mô tả giá</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="rentPriceDescription"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Phí dịch vụ</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="serviceFee"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Phí ô tô</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="carFee"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Giá mô tô</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="motoFee"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Phí ngoài giờ</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="overtimeFee"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Tiền điện</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="electricityFee"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Tiền nước</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="waterFee"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Đặt cọc</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="deposit"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Thanh toán</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="payment"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Thời hạn thuê</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="rentTime"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Thời gian trang trí</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="decorationTime"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Tên quản lý</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="managerName"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Số điện thoại quản lý</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="managerPhone"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Phí môi giới</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="brokerageFee"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Ghi chú</label>
                                        <div class="col-xs-9">
                                            <form:input class="form-control" path="note"/>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3">Loại tòa nhà</label>
                                        <div class="col-xs-9">
                                            <label class="checkbox-inline">
                                                <input type="checkbox" id="typeCode" name="typeCode" value="noi-that">Nội thất
                                            </label>
                                            <label class="checkbox-inline">
                                                <input type="checkbox" id="typeCode" name="typeCode" value="nguyen-can">Nguyên căn
                                            </label>
                                            <label class="checkbox-inline">
                                                <input type="checkbox" id="typeCode" name="typeCode" value="tang-tret">Tầng trệt
                                            </label>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <div class="col-xs-3"></div>
                                        <div class="col-xs-9">
                                            <c:if test="${not empty buildingEdit.id}">
                                                <button class="btn btn-info" type="button" id="btn-addBuilding">
                                                    Cập nhật tòa nhà
                                                </button>
                                                <button class="btn btn-warning" type="button"> 
                                                    Hủy thao tác
                                                </button>
                                            </c:if>

                                            <c:if test="${empty buildingEdit.id}">
                                                <button class="btn btn-info" type="button" id="btn-addBuilding">
                                                    Thêm tòa nhà
                                                </button>
                                                <button class="btn btn-warning" type="button"> 
                                                    Hủy thao tác
                                                </button>
                                            </c:if>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </form:form>
                    </div> <!-- /.row -->

                </div><!-- /.page-content -->
            </div>
        </div><!-- /.main-content -->

        <%@ include file="/common/admin/footer.jsp" %>
        <a href="#" id="btn-scroll-up" class="btn-scroll-up btn btn-sm btn-inverse display">
            <i class="ace-icon fa fa-angle-double-up icon-only bigger-110"></i>
        </a>
    </div><!-- /.main-container -->

    <script>
        $('#btn-addBuilding').click(function (e) {
            e.preventDefault();

            $('#listForm').submit()
        });
    </script>
    
    <script src="<c:url value='/admin/assets/js/bootstrap.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace-elements.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace.min.js'/>"></script>
</body>
</html>