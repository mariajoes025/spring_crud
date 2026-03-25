<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Books</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #ff6ec4, #7873f5);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        color: #fff;
    }

    form {
        background: rgba(255, 255, 255, 0.12);
        backdrop-filter: blur(10px);
        padding: 30px 40px;
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.25);
        text-align: center;
        animation: fadeIn 1s ease-in-out;
    }

    input {
        width: 250px;
        padding: 12px;
        border-radius: 10px;
        border: none;
        margin-top: 10px;
        font-size: 15px;
        transition: 0.3s;
    }

    input:focus {
        outline: none;
        box-shadow: 0 0 10px #fff;
        transform: scale(1.05);
    }

    button {
        width: 150px;
        padding: 12px;
        margin-top: 20px;
        border: none;
        border-radius: 10px;
        background: linear-gradient(90deg, #ff8a00, #e52e71);
        color: white;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        transform: scale(1.1);
        box-shadow: 0 8px 18px rgba(0,0,0,0.3);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>

</head>
<body>
<form action="i">
<input type="text" name="title" placeholder="Enter the title"> <br> <br>
<input type="text" name="author" placeholder="Enter the author"> <br> <br>
<input type="number" name="price" placeholder="Enter the price"> <br> <br>
<button>SUBMIT</button>
</form>
</body>
</html>
