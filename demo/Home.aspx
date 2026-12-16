
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="demo.Home" %>

<!DOCTYPE html>
<html lang="en" xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Home - Dashboard</title>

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
            background: #f1f5fa;
        }

        .navbar {
            height: 70px;
            background: linear-gradient(90deg, #193e68, #28699e);
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 7%;
            color: white;
            box-shadow: 0 3px 12px rgba(0,0,0,0.12);
        }

        .navbar h2 {
            font-size: 22px;
            font-weight: 600;
        }

        .navbar span {
            font-size: 13px;
            color: #d5e5f5;
        }

        .container {
            max-width: 1050px;
            margin: 55px auto;
            padding: 20px;
        }

        .welcome-section {
            background: linear-gradient(120deg, #245b91, #4b8db5);
            padding: 35px;
            border-radius: 14px;
            color: white;
            margin-bottom: 35px;
            box-shadow: 0 8px 22px rgba(36,91,145,0.15);
        }

        .welcome-section h1 {
            font-size: 28px;
            margin-bottom: 10px;
        }

        .welcome-section p {
            color: #e3eff9;
            font-size: 15px;
        }

        .section-title {
            color: #263d59;
            font-size: 20px;
            margin-bottom: 20px;
        }

        .menu-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
        }

        .menu-card {
            background: white;
            padding: 30px;
            border-radius: 13px;
            text-decoration: none;
            display: block;
            border: 1px solid #e5ebf2;
            box-shadow: 0 4px 15px rgba(0,0,0,0.04);
            transition: 0.3s;
        }

        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(36,91,145,0.12);
            border-color: #8db6dc;
        }

        .menu-icon {
            width: 55px;
            height: 55px;
            border-radius: 12px;
            background: #e8f1fb;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 26px;
            margin-bottom: 18px;
        }

        .menu-card h3 {
            color: #245b91;
            font-size: 19px;
            margin-bottom: 9px;
        }

        .menu-card p {
            color: #8491a3;
            font-size: 14px;
            line-height: 1.6;
        }

        .arrow {
            color: #347fba;
            font-size: 20px;
            margin-top: 15px;
        }

        .logout-section {
            margin-top: 35px;
            text-align: right;
        }

        .logout-btn {
            background: #dc4c4c;
            color: white;
            border: none;
            padding: 12px 28px;
            border-radius: 7px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .logout-btn:hover {
            background: #bd3434;
            box-shadow: 0 5px 12px rgba(220,76,76,0.2);
        }

        .footer {
            text-align: center;
            color: #9aa5b4;
            font-size: 12px;
            padding: 25px;
        }

        @media(max-width: 600px) {
            .menu-grid {
                grid-template-columns: 1fr;
            }

            .navbar {
                padding: 0 20px;
            }

            .welcome-section {
                padding: 25px;
            }

            .welcome-section h1 {
                font-size: 23px;
            }
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="navbar">
        <h2>My Application</h2>
        <span>Dashboard</span>
    </div>

    <div class="container">

        <div class="welcome-section">
            <h1>Welcome, <asp:Label ID="lblWelcome" runat="server" />!</h1>
            <p>Welcome to your dashboard. Manage your profile and student records from here.</p>
        </div>

        <h2 class="section-title">Quick Access</h2>

        <div class="menu-grid">

            <a href="Profile.aspx" class="menu-card">
                <div class="menu-icon">👤</div>
                <h3>My Profile</h3>
                <p>View and manage your personal profile information.</p>
                <div class="arrow">→</div>
            </a>

            <a href="StudentList.aspx" class="menu-card">
                <div class="menu-icon">🎓</div>
                <h3>Student List</h3>
                <p>View and manage the available student records.</p>
                <div class="arrow">→</div>
            </a>

        </div>

        <div class="logout-section">
            <asp:Button
                ID="btnLogout"
                runat="server"
                Text="↪ Logout"
                CssClass="logout-btn"
                OnClick="btnLogout_Click" />
        </div>

    </div>

    <div class="footer">
        © 2026 My Application. All Rights Reserved.
    </div>

</form>

</body>
</html>
