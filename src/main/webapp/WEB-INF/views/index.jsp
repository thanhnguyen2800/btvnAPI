<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Product API Demo</title>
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
            justify-content: center;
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
            max-width: 400px;
            width: 100%;
        }
        select {
            width: 100%;
            padding: 10px;
            border: none;
            border-radius: 10px;
            background: #fff;
            color: #ff69b4;
            font-size: 16px;
            margin-bottom: 20px;
            cursor: pointer;
        }
        select:focus {
            outline: none;
            box-shadow: 0 0 5px #ff69b4;
        }
        .api-list {
            margin-top: 30px;
        }
        .api-list h3 {
            text-align: center;
            margin-bottom: 10px;
        }
        .api-list ul {
            list-style: none;
            padding: 0;
        }
        .api-list li {
            background: rgba(255, 255, 255, 0.2);
            margin: 5px 0;
            padding: 10px;
            border-radius: 10px;
            text-align: center;
        }
        .api-list code {
            background: rgba(0,0,0,0.1);
            padding: 2px 5px;
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <h2>Homework API</h2>
    <div class="container">
        <h3>Tùy chọn</h3>
        <select id="optionSelect">
            <option value="">Tùy chọn</option>
            <option value="/categories">1. Xem tất cả danh mục</option>
            <option value="/products/top-sold">2. Top 10 sản phẩm bán nhiều nhất</option>
            <option value="/products/recent">3. 10 sản phẩm mới (<= 7 ngày)</option>
        </select>
    </div>

    <script>
        document.getElementById('optionSelect').addEventListener('change', function() {
            var selectedValue = this.value;
            if (selectedValue) {
                window.location.href = selectedValue;
            }
        });
    </script>
</body>
</html>
