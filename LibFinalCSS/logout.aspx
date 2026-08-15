<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="logout.aspx.cs" Inherits="LibFinalCSS.logout" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Logout</title>

    <style>

        body {
            font-family: Arial, sans-serif;
            background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .logout-box {
            width: 450px;
            background: #ffffff;
            border-radius: 15px;
            padding: 40px;
            text-align: center;
            box-shadow: 0 8px 25px rgba(0,0,0,.25);
        }

        h1 {
            color: #0d6efd;
            margin-bottom: 15px;
            font-size: 30px;
        }

        h2 {
            color: #198754;
            margin-bottom: 25px;
            font-size: 24px;
        }

        p {
            color: #555;
            margin-bottom: 30px;
            font-size: 16px;
        }

        .btnLogin {
            display: inline-block;
            background: #0d6efd;
            color: white;
            text-decoration: none;
            padding: 12px 30px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            transition: 0.3s;
        }

        .btnLogin:hover {
            background: #084298;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(13,110,253,.4);
        }
    </style>

</head>

<body>

    <form id="form1" runat="server">

        <div class="logout-box">

            <h1>Library Management System</h1>

            <h2> Logout Successfully Done</h2>

            <p>
                Thank you for using the Library Management System.
                You have been logged out successfully.
            </p>

            <a href="login.aspx" class="btnLogin"> Back to Login  </a>

        </div>

    </form>

</body>
</html>