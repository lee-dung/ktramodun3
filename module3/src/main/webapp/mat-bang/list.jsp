<%--
  Created by IntelliJ IDEA.
  User: PC
  Date: 24/02/2026
  Time: 4:44 SA
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh Sách Mặt Bằng - TComplex</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px 0;
        }
        .card {
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            border: none;
            border-radius: 15px;
        }
        .card-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px 15px 0 0 !important;
            padding: 20px;
        }
        .table thead th {
            background-color: #f8f9fa;
            font-weight: 600;
        }
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
        }
        .btn-primary:hover {
            background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
        }
        .badge {
            padding: 8px 12px;
            font-size: 0.875rem;
        }
        .search-card {
            background-color: #f8f9fa;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
<div class="container-fluid px-4">
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h3 class="mb-0">
                        <i class="fas fa-building me-2"></i>Quản Lý Mặt Bằng TComplex
                    </h3>
                    <a href="${pageContext.request.contextPath}/mat-bang?action=add" class="btn btn-light">
                        <i class="fas fa-plus me-2"></i>Thêm Mặt Bằng
                    </a>
                </div>
                <div class="card-body">
                    <!-- Success/Error Messages từ Session -->
                    <c:if test="${not empty sessionScope.successMessage}">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            <i class="fas fa-check-circle me-2"></i>${sessionScope.successMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                        <c:remove var="successMessage" scope="session"/>
                    </c:if>

                    <c:if test="${not empty sessionScope.errorMessage}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <i class="fas fa-exclamation-circle me-2"></i>${sessionScope.errorMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                        <c:remove var="errorMessage" scope="session"/>
                    </c:if>

                    <!-- Form Tìm Kiếm -->
                    <div class="search-card">
                        <h5 class="mb-3"><i class="fas fa-search me-2"></i>Tìm Kiếm Mặt Bằng</h5>
                        <form action="${pageContext.request.contextPath}/mat-bang" method="get">
                            <input type="hidden" name="action" value="list">

                            <div class="row g-3">
                                <!-- Loại Mặt Bằng -->
                                <div class="col-md-3">
                                    <label for="loaiMatBang" class="form-label">Loại Mặt Bằng</label>
                                    <select class="form-select" id="loaiMatBang" name="loaiMatBang">
                                        <option value="">-- Tất cả --</option>
                                        <option value="Văn phòng chia sẻ"
                                        ${param.loaiMatBang == 'Văn phòng chia sẻ' ? 'selected' : ''}>
                                            Văn phòng chia sẻ
                                        </option>
                                        <option value="Văn phòng trọn gói"
                                        ${param.loaiMatBang == 'Văn phòng trọn gói' ? 'selected' : ''}>
                                            Văn phòng trọn gói
                                        </option>
                                    </select>
                                </div>

                                <!-- Giá từ -->
                                <div class="col-md-2">
                                    <label for="giaMin" class="form-label">Giá từ (VNĐ)</label>
                                    <input type="number" class="form-control" id="giaMin" name="giaMin"
                                           placeholder="1000000" value="${param.giaMin}" step="100000">
                                </div>

                                <!-- Giá đến -->
                                <div class="col-md-2">
                                    <label for="giaMax" class="form-label">Giá đến (VNĐ)</label>
                                    <input type="number" class="form-control" id="giaMax" name="giaMax"
                                           placeholder="20000000" value="${param.giaMax}" step="100000">
                                </div>

                                <!-- Tầng -->
                                <div class="col-md-2">
                                    <label for="tang" class="form-label">Tầng</label>
                                    <select class="form-select" id="tang" name="tang">
                                        <option value="">-- Tất cả --</option>
                                        <c:forEach begin="1" end="15" var="i">
                                            <option value="${i}" ${param.tang == i ? 'selected' : ''}>
                                                Tầng ${i}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>

                                <!-- Buttons -->
                                <div class="col-md-3 d-flex align-items-end">
                                    <button type="submit" class="btn btn-primary me-2">
                                        <i class="fas fa-search me-2"></i>Tìm kiếm
                                    </button>
                                    <a href="${pageContext.request.contextPath}/mat-bang?action=list"
                                       class="btn btn-secondary">
                                        <i class="fas fa-redo me-2"></i>Đặt lại
                                    </a>
                                </div>
                            </div>
                        </form>
                    </div>

                    <!-- Bảng Danh Sách -->
                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead>
                            <tr>
                                <th>STT</th>
                                <th>Mã Mặt Bằng</th>
                                <th>Trạng Thái</th>
                                <th>Diện Tích (m²)</th>
                                <th>Tầng</th>
                                <th>Loại Mặt Bằng</th>
                                <th>Giá Tiền (VNĐ)</th>
                                <th>Ngày Bắt Đầu</th>
                                <th>Ngày Kết Thúc</th>
                                <th>Thao Tác</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:choose>
                                <c:when test="${empty matBangList}">
                                    <tr>
                                        <td colspan="10" class="text-center py-4">
                                            <i class="fas fa-inbox fa-3x text-muted mb-3 d-block"></i>
                                            <p class="text-muted">Không tìm thấy mặt bằng nào</p>
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach items="${matBangList}" var="mb" varStatus="status">
                                        <tr>
                                            <td>${status.index + 1}</td>
                                            <td><strong>${mb.maMatBang}</strong></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${mb.trangThai == 'Trống'}">
                                                        <span class="badge bg-success">${mb.trangThai}</span>
                                                    </c:when>
                                                    <c:when test="${mb.trangThai == 'Hạ tầng'}">
                                                        <span class="badge bg-warning text-dark">${mb.trangThai}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-info">${mb.trangThai}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td><fmt:formatNumber value="${mb.dienTich}" pattern="#,##0.0"/></td>
                                            <td>Tầng ${mb.tang}</td>
                                            <td>${mb.loaiMatBang}</td>
                                            <td><fmt:formatNumber value="${mb.giaTien}" pattern="#,###"/> đ</td>
                                            <td><fmt:formatDate value="${mb.ngayBatDau}" pattern="dd/MM/yyyy"/></td>
                                            <td><fmt:formatDate value="${mb.ngayKetThuc}" pattern="dd/MM/yyyy"/></td>
                                            <td>
                                                <button class="btn btn-danger btn-sm"
                                                        onclick="confirmDelete(${mb.id}, '${mb.maMatBang}')">
                                                    <i class="fas fa-trash"></i> Xóa
                                                </button>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                            </tbody>
                        </table>
                    </div>

                    <!-- Thống kê -->
                    <c:if test="${not empty matBangList}">
                        <div class="mt-3">
                            <p class="text-muted mb-0">
                                <i class="fas fa-info-circle me-2"></i>
                                Tổng số: <strong>${matBangList.size()}</strong> mặt bằng
                                (Sắp xếp tăng dần theo diện tích)
                            </p>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- Delete Confirmation -->
<script>
    function confirmDelete(id, maMatBang) {
        const message = `Bạn có chắc chắn muốn xóa mặt bằng với mã số ${maMatBang} không?`;

        if (confirm(message)) {
            window.location.href = '${pageContext.request.contextPath}/mat-bang?action=delete&id=' + id;
        }
    }
</script>
</body>
</html>
