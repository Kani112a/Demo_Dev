
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="demo.Profile" %>

<!DOCTYPE html>
<html lang="en" xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Profile</title>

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
            align-items: center;
            justify-content: space-between;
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
            max-width: 750px;
            margin: 55px auto;
            padding: 20px;
        }

        .profile-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 6px 25px rgba(0,0,0,0.07);
            border: 1px solid #e5ebf2;
        }

        .profile-header {
            background: linear-gradient(120deg, #245b91, #4b8db5);
            padding: 35px;
            text-align: center;
            color: white;
        }

        .profile-avatar {
            width: 85px;
            height: 85px;
            background: white;
            color: #245b91;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 38px;
            margin: 0 auto 15px;
            border: 4px solid rgba(255,255,255,0.4);
        }

        .profile-header h2 {
            font-size: 25px;
            margin-bottom: 6px;
        }

        .profile-header p {
            color: #e3eff9;
            font-size: 14px;
        }

        .profile-details {
            padding: 30px 35px;
        }

        .section-title {
            color: #263d59;
            font-size: 18px;
            margin-bottom: 22px;
        }

        .detail-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 18px 15px;
            border-bottom: 1px solid #edf0f4;
            gap: 15px;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label {
            color: #8290a3;
            font-size: 14px;
            font-weight: 600;
        }

        .detail-value {
            color: #263d59;
            font-size: 15px;
            font-weight: 600;
            text-align: right;
            overflow-wrap: anywhere;
        }

        .back-section {
            padding: 0 35px 30px;
        }

        .back-btn {
            display: inline-block;
            background: #245b91;
            color: white;
            text-decoration: none;
            padding: 12px 25px;
            border-radius: 7px;
            font-size: 14px;
            font-weight: 600;
            transition: 0.3s;
        }

        .back-btn:hover {
            background: #194674;
            transform: translateY(-2px);
        }

        .footer {
            text-align: center;
            color: #9aa5b4;
            font-size: 12px;
            padding: 25px;
        }

        @media(max-width: 600px) {
            .navbar {
                padding: 0 20px;
            }

            .profile-details {
                padding: 25px 20px;
            }

            .back-section {
                padding: 0 20px 25px;
            }

            .detail-row {
                padding: 15px 5px;
            }
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="navbar">
        <h2>My Application</h2>
        <span>My Profile</span>
    </div>

    <div class="container">

        <div class="profile-card">

            <div class="profile-header">
                <div class="profile-avatar">👤</div>
                <h2>My Profile</h2>
                <p>View your account information</p>
            </div>

            <div class="profile-details">

                <h3 class="section-title">Personal Information</h3>

                <div class="detail-row">
                    <span class="detail-label">Username</span>
                    <span class="detail-value">
                        <asp:Label ID="lblUser" runat="server" />
                    </span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Full Name</span>
                    <span class="detail-value">
                        <asp:Label ID="lblName" runat="server" />
                    </span>
                </div>

            </div>

            <div class="back-section">
                <asp:HyperLink
                    ID="lnkBack"
                    NavigateUrl="Home.aspx"
                    runat="server"
                    Text="← Back to Dashboard"
                    CssClass="back-btn" />
            </div>

        </div>

    </div>

    <div class="footer">
        © 2026 My Application. All Rights Reserved.
    </div>

</form>

</body>
</html>
