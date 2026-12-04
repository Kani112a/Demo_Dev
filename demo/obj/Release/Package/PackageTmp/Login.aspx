<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="demo.Login" %>

<!DOCTYPE html>

<html>
<head runat="server">
    <title>Login</title>
</head>
<body>

<form id="form1" runat="server">

<div>

<h2>Login</h2>

Username

<asp:TextBox ID="txtUser" runat="server"></asp:TextBox>

<br /><br />

Password

<asp:TextBox ID="txtPassword"
    TextMode="Password"
    runat="server"></asp:TextBox>

<br /><br />

<asp:Button
    ID="btnLogin"
    runat="server"
    Text="Login"
    OnClick="btnLogin_Click" />

<br /><br />

<asp:Label
    ID="lblMsg"
    ForeColor="Red"
    runat="server" />

</div>

</form>

</body>
</html>
