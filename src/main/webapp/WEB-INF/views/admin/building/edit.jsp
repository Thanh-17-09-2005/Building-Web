<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ include file="/common/taglib.jsp" %>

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
                </div>

                <div class="page-content">
                    <div class="page-header">
                        <h1 style="font-family: Arial, Helvetica, sans-serif;">
                            Thêm tòa nhà
                            <small>
                                <i class="ace-icon fa fa-angle-double-right"></i>
                                overview &amp; stats
                            </small>
                        </h1>
                    </div><!-- /.page-header -->

                    <!-- Thêm tòa nhà -->
                    <div class="row" style="font-family: Arial, Helvetica, sans-serif;">
                        <div class="col-xs-12">
                            <form class="form-horizontal" role="form" id="form-edit">
                                <div class="form-group">
                                    <label class="col-xs-3">Tên tòa nhà</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="text" id="name" name="name">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Quận</label>
                                    <div class="col-xs-2">
                                        <select class="form-control" id="districtId" name="districtId">
                                            <option value="">----Chọn quận----</option>
                                            <option value="1">Quận Thanh Xuân</option>
                                            <option value="2">Quận Cầu Giấy</option>
                                            <option value="3">Quận Hoàn Kiếm</option>
                                        </select>
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Phường</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="text" id="ward" name="ward">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Đường</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="text" id="street" name="street">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Kết cấu</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="text" id="structure" name="structure">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Số tầng hầm</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="number" id="numberOfBasement" name="numberOfBasement">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Diện tích sàn</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="text" id="floorArea" name="floorArea">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Hướng</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="text" id="direction" name="direction">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Hạng</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="number" id="level" name="level">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Diện tích thuê</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="text" id="rentArea" name="rentArea">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Giá thuê</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="number" id="rentPrice" name="rentPrice">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Mô tả giá</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="text" id="rentPriceDescription" name="rentPriceDescription">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Phí dịch vụ</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="number" id="serviceFee" name="serviceFee">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Phí ô tô</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="number" id="carFee" name="carFee">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Giá mô tô</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="number" id="motorbikeFee" name="motorbikeFee">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Phí ngoài giờ</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="number" id="overtimeFee" name="overtimeFee">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Tiền điện</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="number" id="electricityFee" name="electricityFee">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Tiền nước</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="number" id="waterFee" name="waterFee">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Đặt cọc</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="number" id="deposit" name="deposit">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Thanh toán</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="number" id="payment" name="payment">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Thời hạn thuê</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="number" id="rentTime" name="rentTime">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Thời gian trang trí</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="number" id="decorationTime" name="decorationTime">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Tên quản lý</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="text" id="managerName" name="managerName">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Số điện thoại quản lý</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="text" id="managerPhoneNumber" name="managerPhoneNumber">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Phí môi giới</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="number" id="brokerageFee" name="brokerageFee">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-xs-3">Ghi chú</label>
                                    <div class="col-xs-9">
                                        <input class="form-control" type="text" id="note" name="note">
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
                                        <button class="btn btn-success" type="button" id="btn-addBuilding">
                                            Thêm tòa nhà
                                        </button>
                                        <button class="btn btn-warning" type="button"> 
                                            Hủy thao tác
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div> <!-- /.row -->

                </div><!-- /.page-content -->
            </div>
        </div><!-- /.main-content -->

        <%@ include file="/common/admin/footer.jsp" %>
        <a href="#" id="btn-scroll-up" class="btn-scroll-up btn btn-sm btn-inverse display">
            <i class="ace-icon fa fa-angle-double-up icon-only bigger-110"></i>
        </a>
    </div><!-- /.main-container -->
    
    <script src="<c:url value='/admin/assets/js/bootstrap.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace-elements.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace.min.js'/>"></script>
</body>
</html>