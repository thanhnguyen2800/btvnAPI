<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>10 sản phẩm mới</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #fbd0e5, #ffb6c1);
            color: #fff;
            margin: 0;
            padding: 20px;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        h2 {
            text-align: center;
            margin-bottom: 30px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }
        .container {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
            max-width: 1200px;
            width: 100%;
            margin-bottom: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            overflow: hidden;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
        }
        th {
            background: rgba(255, 255, 255, 0.2);
            color: #ff69b4;
            font-weight: bold;
        }
        tr:nth-child(even) {
            background: rgba(255, 255, 255, 0.05);
        }
        a {
            color: #ff69b4;
            text-decoration: none;
            padding: 5px 10px;
            border-radius: 5px;
            background: rgba(255, 255, 255, 0.2);
            transition: background 0.3s;
        }
        a:hover {
            background: rgba(255, 255, 255, 0.3);
        }
        .back-link {
            text-align: center;
            margin-top: 20px;
        }
        .no-products {
            text-align: center;
            font-style: italic;
        }
    </style>
</head>
<body>
    <h2>10 sản phẩm được tạo trong 7 ngày gần đây</h2>
    <div class="container">
        <c:if test="${empty products}">
            <p class="no-products">Không có sản phẩm mới trong 7 ngày gần đây.</p>
        </c:if>
        <c:if test="${not empty products}">
            <table>
                <tr>
                    <th>#</th>
                    <th>ID</th>
                    <th>Tên sản phẩm</th>
                    <th>Danh mục</th>
                    <th>Giá</th>
                    <th>Số lượng bán</th>
                    <th>Ngày tạo</th>
                </tr>
                <c:forEach var="p" items="${products}" varStatus="st">
                    <tr>
                        <td>${st.index + 1}</td>
                        <td>${p.id}</td>
                        <td>${p.name}</td>
                        <td>
                            <c:if test="${p.category != null}">
                                ${p.category.name}
                            </c:if>
                        </td>
                        <td>${p.price}</td>
                        <td>${p.quantitySold}</td>
                        <td>${p.createdAt}</td>
                    </tr>
                </c:forEach>
            </table>
        </c:if>
    </div>
    <div class="back-link">
        <a href="/">Về trang chủ</a>
    </div>
</body>
</html>
