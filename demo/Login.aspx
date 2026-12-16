
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="demo.Login" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Login</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #101e3d, #245b91, #4b8db5);
        }

        .login-wrapper {
            width: 500px;
            padding: 20px;
        }

        .login-card {
            background: #ffffff;
            padding: 40px 35px;
            border-radius: 16px;
            box-shadow: 0 15px 45px rgba(0,0,0,0.25);
        }

        .login-header {
            text-align: center;
            margin-bottom: 32px;
        }

        .login-icon {
            width: 65px;
            height: 65px;
            margin: 0 auto 15px;
            background: #e8f1fb;
            color: #245b91;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
        }

        .login-header h2 {
            color: #1d3557;
            font-size: 27px;
            margin-bottom: 7px;
        }

        .login-header p {
            color: #8290a3;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 22px;
        }

        .form-group label {
            display: block;
            color: #34445c;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 9px;
        }

        .form-control {
            width: 100%;
            height: 46px;
            padding: 0 14px;
            border: 1px solid #dce3ed;
            border-radius: 8px;
            font-size: 14px;
            color: #34445c;
            outline: none;
            transition: 0.3s;
        }

        .form-control:focus {
            border-color: #3478b9;
            box-shadow: 0 0 0 3px rgba(52,120,185,0.12);
        }

        .login-btn {
            width: 100%;
            height: 47px;
            border: none;
            border-radius: 8px;
            background: linear-gradient(90deg, #245b91, #347fba);
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .login-btn:hover {
            background: linear-gradient(90deg, #194674, #28699e);
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(36,91,145,0.25);
        }

        .error-message {
            display: block;
            text-align: center;
            margin-top: 18px;
            font-size: 13px;
        }

        .login-footer {
            text-align: center;
            margin-top: 28px;
            color: #9aa5b4;
            font-size: 12px;
        }

        @media(max-width: 480px) {
            .login-card {
                padding: 32px 24px;
            }
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="login-wrapper">

        <div class="login-card">

            <div class="login-header">
                <div class="login-icon">🔐</div>
                <h2>Welcome Back!</h2>
                <p>Please login to continue</p>
            </div>

            <div class="form-group">
                <label for="txtUser">Username</label>
                <asp:TextBox ID="txtUser"
                    runat="server"
                    CssClass="form-control"
                    placeholder="Enter your username">
                </asp:TextBox>
            </div>

            <div class="form-group">
                <label for="txtPassword">Password</label>
                <asp:TextBox ID="txtPassword"
                    runat="server"
                    TextMode="Password"
                    CssClass="form-control"
                    placeholder="Enter your password">
                </asp:TextBox>
            </div>

            <asp:Button ID="btnLogin"
                runat="server"
                Text="Signin"
                CssClass="login-btn"
                OnClick="btnLogin_Click" />

            <asp:Label ID="lblMsg"
                runat="server"
                CssClass="error-message"
                ForeColor="Red">
            </asp:Label>

            <div class="login-footer">
                © 2026 Demo Application. All Rights Reserved.
            </div>

        </div>

    </div>

</form>

</body>
</html>
