<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="LibFinalCSS.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Library Management System</title>

    <style>

    
        body{
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
        }


        .login-box{

            width:450px;
            padding:40px;
            background:rgba(255,255,255,0.12);

            border-radius:20px;

            border:1px solid rgba(255,255,255,0.3);

            box-shadow:0 0 30px rgba(0,0,0,0.5);

        }


        .login-box h1{

            text-align:center;

            color:white;

            font-size:30px;

            margin-bottom:35px;

            text-shadow:0 0 15px #00d4ff;
        }


        .form-group{

            width:100%;
            

        }


        .lbl{

            color:white;

            font-size:18px;

            font-weight:bold;

            padding:12px;

        }


        .txtbox{

            width:100%;

            height:35px;

            padding:12px;

            color:white;

            background:rgba(255,255,255,0.15);

            border-radius:10px;

            border:1px solid rgba(255,255,255,0.4);

            font-size:16px;

        }


        .txtbox:focus{

            box-shadow:0 0 15px ;

            border-color:#00d4ff;

        }


        .btnLogin{

            width:100%;

            height:45px;

            margin-top:15px;

            border:none;

            border-radius:25px;

            background:linear-gradient(90deg,#00c6ff,#0072ff);

            color:white;

            font-size:18px;

            font-weight:bold;

            cursor:pointer;

            box-shadow:0 0 15px #00c6ff;

            transition:0.3s;

        }


        .btnLogin:hover{


            background:linear-gradient;

            box-shadow:0 0 25px #8e2de2;

        }


        @media(max-width:500px){

            .login-box{

                width:90%;

            }

            .login-box h1{

                font-size:24px;

            }

        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <div class="login-box">

        <h1>Library Management System</h1>

        <table class="form-group">

            <tr>
                <td class="lbl">Login ID</td>
                <td>
                    <asp:TextBox ID="TextBox1" runat="server" CssClass="txtbox"></asp:TextBox>
                </td>
            </tr>


            <tr>
                <td class="lbl">Password</td>
                <td>
                    <asp:TextBox ID="TextBox2" runat="server" 
                    TextMode="Password" CssClass="txtbox"></asp:TextBox>
                </td>
            </tr>

            <tr>
                <td></td>
                <td>
                    <asp:Button ID="Button1" runat="server"  Text="Login"  CssClass="btnLogin" OnClick="Button1_Click1" />
                </td>
            </tr>

        </table>

    </div>

</form>

</body>
</html>