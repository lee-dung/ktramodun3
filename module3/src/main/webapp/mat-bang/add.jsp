<%--
  Created by IntelliJ IDEA.
  User: PC
  Date: 24/02/2026
  Time: 4:35 SA
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Thêm Mặt Bằng Mới - TComplex</title>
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
    .form-label {
      font-weight: 600;
      color: #495057;
    }
    .btn-primary {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      border: none;
    }
    .btn-primary:hover {
      background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
    }
    .error-message {
      color: #dc3545;
      font-size: 0.875rem;
      margin-top: 0.25rem;
      display: none;
    }
    .is-invalid {
      border-color: #dc3545;
    }
  </style>
</head>
<body>
<div class="container">
  <div class="row justify-content-center">
    <div class="col-lg-8">
      <div class="card">
        <div class="card-header">
          <h3 class="mb-0"><i class="fas fa-building me-2"></i>Thêm Mặt Bằng Cho Thuê Mới</h3>
        </div>
        <div class="card-body p-4">
          <!-- Error Message -->
          <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
              <i class="fas fa-exclamation-circle me-2"></i>${errorMessage}
              <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
          </c:if>

          <!-- Form thêm mới - POST to Servlet -->
          <form id="addMatBangForm" action="${pageContext.request.contextPath}/mat-bang" method="post">
            <input type="hidden" name="action" value="add">

            <div class="row">
              <!-- Mã mặt bằng -->
              <div class="col-md-6 mb-3">
                <label for="maMatBang" class="form-label">
                  Mã Mặt Bằng <span class="text-danger">*</span>
                </label>
                <input type="text" class="form-control" id="maMatBang" name="maMatBang"
                       placeholder="VD: ABC-12-34" value="${maMatBang}" required>
                <div class="error-message" id="maMatBangError"></div>
                <small class="form-text text-muted">Định dạng: XXX-XX-XX</small>
              </div>

              <!-- Trạng thái -->
              <div class="col-md-6 mb-3">
                <label for="trangThai" class="form-label">
                  Trạng Thái <span class="text-danger">*</span>
                </label>
                <select class="form-select" id="trangThai" name="trangThai" required>
                  <option value="">-- Chọn trạng thái --</option>
                  <option value="Trống" ${trangThai == 'Trống' ? 'selected' : ''}>Trống</option>
                  <option value="Hạ tầng" ${trangThai == 'Hạ tầng' ? 'selected' : ''}>Hạ tầng</option>
                  <option value="Đầy đủ" ${trangThai == 'Đầy đủ' ? 'selected' : ''}>Đầy đủ</option>
                </select>
                <div class="error-message" id="trangThaiError"></div>
              </div>

              <!-- Diện tích -->
              <div class="col-md-6 mb-3">
                <label for="dienTich" class="form-label">
                  Diện Tích (m²) <span class="text-danger">*</span>
                </label>
                <input type="number" step="0.1" class="form-control" id="dienTich"
                       name="dienTich" placeholder="VD: 50.5" value="${dienTich}" required>
                <div class="error-message" id="dienTichError"></div>
                <small class="form-text text-muted">Phải lớn hơn 20m²</small>
              </div>

              <!-- Tầng -->
              <div class="col-md-6 mb-3">
                <label for="tang" class="form-label">
                  Tầng <span class="text-danger">*</span>
                </label>
                <select class="form-select" id="tang" name="tang" required>
                  <option value="">-- Chọn tầng --</option>
                  <c:forEach begin="1" end="15" var="i">
                    <option value="${i}" ${tang == i ? 'selected' : ''}>Tầng ${i}</option>
                  </c:forEach>
                </select>
                <div class="error-message" id="tangError"></div>
              </div>

              <!-- Loại mặt bằng -->
              <div class="col-md-6 mb-3">
                <label for="loaiMatBang" class="form-label">
                  Loại Mặt Bằng <span class="text-danger">*</span>
                </label>
                <select class="form-select" id="loaiMatBang" name="loaiMatBang" required>
                  <option value="">-- Chọn loại --</option>
                  <option value="Văn phòng chia sẻ" ${loaiMatBang == 'Văn phòng chia sẻ' ? 'selected' : ''}>
                    Văn phòng chia sẻ
                  </option>
                  <option value="Văn phòng trọn gói" ${loaiMatBang == 'Văn phòng trọn gói' ? 'selected' : ''}>
                    Văn phòng trọn gói
                  </option>
                </select>
                <div class="error-message" id="loaiMatBangError"></div>
              </div>

              <!-- Giá tiền -->
              <div class="col-md-6 mb-3">
                <label for="giaTien" class="form-label">
                  Giá Tiền (VNĐ) <span class="text-danger">*</span>
                </label>
                <input type="number" step="100000" class="form-control" id="giaTien"
                       name="giaTien" placeholder="VD: 5000000" value="${giaTien}" required>
                <div class="error-message" id="giaTienError"></div>
                <small class="form-text text-muted">Phải lớn hơn 1.000.000 VNĐ</small>
              </div>

              <!-- Ngày bắt đầu -->
              <div class="col-md-6 mb-3">
                <label for="ngayBatDau" class="form-label">
                  Ngày Bắt Đầu <span class="text-danger">*</span>
                </label>
                <input type="text" class="form-control" id="ngayBatDau" name="ngayBatDau"
                       placeholder="dd/mm/yyyy" value="${ngayBatDau}" required>
                <div class="error-message" id="ngayBatDauError"></div>
                <small class="form-text text-muted">Định dạng: dd/mm/yyyy</small>
              </div>

              <!-- Ngày kết thúc -->
              <div class="col-md-6 mb-3">
                <label for="ngayKetThuc" class="form-label">
                  Ngày Kết Thúc <span class="text-danger">*</span>
                </label>
                <input type="text" class="form-control" id="ngayKetThuc" name="ngayKetThuc"
                       placeholder="dd/mm/yyyy" value="${ngayKetThuc}" required>
                <div class="error-message" id="ngayKetThucError"></div>
                <small class="form-text text-muted">Định dạng: dd/mm/yyyy</small>
              </div>
            </div>

            <div class="d-flex justify-content-between mt-4">
              <a href="${pageContext.request.contextPath}/mat-bang?action=list" class="btn btn-secondary">
                <i class="fas fa-arrow-left me-2"></i>Quay lại
              </a>
              <button type="submit" class="btn btn-primary">
                <i class="fas fa-save me-2"></i>Thêm Mặt Bằng
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- Validation Script - Giống như trước -->
<script>
  document.getElementById('addMatBangForm').addEventListener('submit', function(e) {
    let isValid = true;
    document.querySelectorAll('.error-message').forEach(el => el.style.display = 'none');
    document.querySelectorAll('.is-invalid').forEach(el => el.classList.remove('is-invalid'));

    // Validate Mã mặt bằng
    const maMatBang = document.getElementById('maMatBang').value.trim();
    const maMatBangPattern = /^[A-Z0-9]{3}-[A-Z0-9]{2}-[A-Z0-9]{2}$/;
    if (!maMatBangPattern.test(maMatBang)) {
      showError('maMatBang', 'Mã mặt bằng phải đúng định dạng XXX-XX-XX');
      isValid = false;
    }

    // Validate Trạng thái
    const trangThai = document.getElementById('trangThai').value;
    if (!trangThai || !['Trống', 'Hạ tầng', 'Đầy đủ'].includes(trangThai)) {
      showError('trangThai', 'Vui lòng chọn trạng thái hợp lệ');
      isValid = false;
    }

    // Validate Diện tích
    const dienTich = parseFloat(document.getElementById('dienTich').value);
    if (isNaN(dienTich) || dienTich <= 20) {
      showError('dienTich', 'Diện tích phải lớn hơn 20m²');
      isValid = false;
    }

    // Validate Tầng
    const tang = parseInt(document.getElementById('tang').value);
    if (isNaN(tang) || tang < 1 || tang > 15) {
      showError('tang', 'Vui lòng chọn tầng từ 1 đến 15');
      isValid = false;
    }

    // Validate Loại
    const loaiMatBang = document.getElementById('loaiMatBang').value;
    if (!loaiMatBang || !['Văn phòng chia sẻ', 'Văn phòng trọn gói'].includes(loaiMatBang)) {
      showError('loaiMatBang', 'Vui lòng chọn loại mặt bằng hợp lệ');
      isValid = false;
    }

    // Validate Giá
    const giaTien = parseFloat(document.getElementById('giaTien').value);
    if (isNaN(giaTien) || giaTien <= 1000000) {
      showError('giaTien', 'Giá tiền phải lớn hơn 1.000.000 VNĐ');
      isValid = false;
    }

    // Validate Ngày
    const datePattern = /^(0[1-9]|[12][0-9]|3[01])\/(0[1-9]|1[0-2])\/\d{4}$/;
    const ngayBatDau = document.getElementById('ngayBatDau').value.trim();
    if (!datePattern.test(ngayBatDau)) {
      showError('ngayBatDau', 'Ngày phải đúng định dạng dd/mm/yyyy');
      isValid = false;
    }

    const ngayKetThuc = document.getElementById('ngayKetThuc').value.trim();
    if (!datePattern.test(ngayKetThuc)) {
      showError('ngayKetThuc', 'Ngày phải đúng định dạng dd/mm/yyyy');
      isValid = false;
    }

    if (!isValid) {
      e.preventDefault();
    }
  });

  function showError(fieldId, message) {
    const field = document.getElementById(fieldId);
    const errorDiv = document.getElementById(fieldId + 'Error');
    field.classList.add('is-invalid');
    errorDiv.textContent = message;
    errorDiv.style.display = 'block';
  }
</script>
</body>
</html>
