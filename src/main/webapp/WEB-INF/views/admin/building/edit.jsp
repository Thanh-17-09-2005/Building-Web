<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ include file="/common/taglib.jsp" %>

<c:url var="buildingAPI" value="/api/building"/>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Thông tin tòa nhà</title>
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
                    <form:form modelAttribute="buildingEdit"> <!-- + -->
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
                    <form:form class="page-header" modelAttribute="buildingEdit"> <!-- + -->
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

                    <!-- Thêm hoặc cập nhật tòa nhà -->
                    <div class="row" style="font-family: Arial, Helvetica, sans-serif;">
                        <form:form id="form-edit" modelAttribute="buildingEdit" method="POST">
                            <div class="col-xs-12">
                                <div class="form-horizontal">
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
                                                <form:options items="${districts}"/>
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
                                        <div class="col-xs-3" id="typeCode" style="display: flex; flex-direction: row; justify-content: space-between;">
                                            <c:if test="${empty buildingEdit.id}">
                                                <form:checkboxes items="${typeCodes}" path="typeCode"/>
                                            </c:if>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-xs-3 no-padding-right">Hình đại diện</label>
                                        <input class="col-xs-3 no-padding-right" type="file" id="uploadImage"/>
                                        <div class="col-xs-3">
                                            <c:if test="${not empty buildingEdit.image}">
                                                <c:set var="imagePath" value="/repository${buildingEdit.image}"/>
                                                <img src="${imagePath}" id="viewImage" width="300px" height="300px" style="margin-top: 50px" alt="Ảnh tòa nhà">
                                            </c:if>
                                            <c:if test="${empty buildingEdit.image}">
                                                <img src="/admin/image/default.png" id="viewImage" width="300px" height="300px" alt="Ảnh mặc định">
                                            </c:if>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <div class="col-xs-3"></div>
                                        <div class="col-xs-9">
                                            <c:if test="${not empty buildingEdit.id}">
                                                <button class="btn btn-info" type="button" id="btn-AddOrUpdateBuilding">
                                                    Cập nhật tòa nhà
                                                </button>
                                                <button class="btn btn-warning" type="button" id="btn-CancelBuilding">
                                                    Hủy thao tác
                                                </button>
                                                <img src="/img/loading.gif" style="display: none; height: 100px" id="loading_image">
                                            </c:if>

                                            <c:if test="${empty buildingEdit.id}">
                                                <button class="btn btn-info" type="button" id="btn-AddOrUpdateBuilding">
                                                    Thêm tòa nhà
                                                </button>
                                                <button class="btn btn-warning" type="button" id="btn-CancelBuilding">
                                                    Hủy thao tác
                                                </button>
                                                <img src="/img/loading.gif" style="display: none; height: 100px" id="loading_image">
                                            </c:if>
                                        </div>
                                    </div>

                                    <form:hidden path="id" id="buildingId"/>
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
        var imageBase64 = '';
        var imageName = '';

        $('#btn-AddOrUpdateBuilding').click(function() {
            var data = {};
            var typeCode = [];
            var formData = $('#form-edit').serializeArray();

            $.each(formData, function(i, v) {
                if (v.name !== 'typeCode') {
                    data["" + v.name + ""] = v.value;
                } else {
                    typeCode.push(v.value);
                }
            });

            data['typeCode'] = typeCode;

            if (imageBase64 !== '') {
                data['imageBase64'] = imageBase64;
                data['imageName'] = imageName;
            }

            if (typeCode.length > 0) {
                addOrUpdateBuilding(data);
                if ($('#buildingId').val()) {
                    alert("Cập nhật tòa nhà thành công!");
                } else {
                    alert("Thêm tòa nhà thành công!");
                }
            } else {
                alert("Vui lòng không để trống loại tòa nhà!");
                window.location.href = "<c:url value='/admin/building-edit?typeCode=require'/>";
            }

            $('#loading_image').show();
        });

        function addOrUpdateBuilding(data) {
            // Call API
            $.ajax({
                type: "POST",
                url: "${buildingAPI}",
                data: JSON.stringify(data),
                contentType: "application/json",
                success: function (response) {
                    if ($('#buildingId').val()) {
                        console.log("Update building success!");
                    } else {
                        console.log("Add building success!");
                    }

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

        $('#btn-CancelBuilding').click(function() {
            window.location.href = "<c:url value='/admin/building-list'/>";
        });

        function loadTypeCode(buildingId){
            $.ajax({
                url: "${buildingAPI}/" + buildingId + "/types",
                type: "GET",
                dataType: 'json',
                success: function (response) {
                    var row = '';

                    $.each(response.data, function (index, item) {
                        row += '<span>';
                        row += '<input type="checkbox" name="typeCode" value="' + item.typeCode + '" ' + item.checked + '>';
                        row += '<label>' + item.typeName + '</label>';
                        row += '</span>';
                    });

                    $('#typeCode').html(row);

                    console.info("Load type code success!");
                },
                error: function (xhr, status, error) {
                    console.log("Error!");
                    console.log(xhr.responseText);
                    console.log(status);
                    console.log(error);
                }
            });
        }

        var buildingId = $('#buildingId').val();

        if (buildingId) {
            loadTypeCode(buildingId);
        }

        function openImage(input, imageView) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();

                reader.onload = function (e) {
                    $('#' + imageView).attr('src', reader.result);
                }

                reader.readAsDataURL(input.files[0]);
            }
        }

        $('#uploadImage').change(function (event) {
            var reader = new FileReader();
            var file = $(this)[0].files[0];

            reader.onload = function(e) {
                imageBase64 = e.target.result;
                imageName = file.name; // tên hình không dấu, khoảng cách. Đặt theo format sau: a-b-c
            };

            reader.readAsDataURL(file);

            openImage(this, "viewImage");
        });
    </script>
    
    <script src="<c:url value='/admin/assets/js/bootstrap.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace-elements.min.js'/>"></script>
    <script src="<c:url value='/admin/assets/js/ace.min.js'/>"></script>
</body>
</html>