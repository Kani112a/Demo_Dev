
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentList.aspx.cs" Inherits="demo.StudentList" %>

<!DOCTYPE html>
<html lang="en" xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student List</title>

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
            max-width: 1100px;
            margin: 45px auto;
            padding: 20px;
        }

        .page-header {
            margin-bottom: 25px;
        }

        .page-header h1 {
            color: #263d59;
            font-size: 27px;
            margin-bottom: 8px;
        }

        .page-header p {
            color: #8491a3;
            font-size: 14px;
        }

        .table-card {
            background: white;
            padding: 25px;
            border-radius: 13px;
            border: 1px solid #e5ebf2;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            overflow-x: auto;
        }

        .table-title {
            color: #263d59;
            font-size: 18px;
            margin-bottom: 20px;
        }

        .student-grid {
            width: 100%;
            border-collapse: collapse;
            min-width: 500px;
        }

        .student-grid th {
            background: #245b91;
            color: white;
            padding: 15px 18px;
            text-align: left;
            font-size: 14px;
            font-weight: 600;
            white-space: nowrap;
        }

        .student-grid td {
            padding: 14px 18px;
            border-bottom: 1px solid #edf0f4;
            color: #46566c;
            font-size: 14px;
        }

        .student-grid tr:nth-child(even) td {
            background: #f5f8fc;
        }

        .student-grid tr:hover td {
            background: #e8f1fb;
        }

        .student-grid tr:last-child td {
            border-bottom: none;
        }

        .back-section {
            margin-top: 25px;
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

            .container {
                margin: 25px auto;
                padding: 15px;
            }

            .table-card {
                padding: 15px;
            }
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="navbar">
        <h2>My Application</h2>
        <span>Student Management</span>
    </div>

    <div class="container">

        <div class="page-header">
            <h1>Student List</h1>
            <p>View and manage all student records.</p>
        </div>

        <div class="table-card">

            <h3 class="table-title">Student Records</h3>

            <asp:GridView
                ID="GridView1"
                runat="server"
                AutoGenerateColumns="true"
                CssClass="student-grid"
                GridLines="None"
                EmptyDataText="No student records available."
                Width="100%">
            </asp:GridView>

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

    <div class="footer">
        © 2026 My Application. All Rights Reserved.
    </div>

</form>

</body>
</html>
