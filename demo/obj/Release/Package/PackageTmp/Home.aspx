<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="demo.Home" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form runat="server">

<h2>Home Page</h2>

<asp:Label
ID="lblWelcome"
runat="server" />

<br /><br />

<asp:HyperLink
NavigateUrl="Profile.aspx"
runat="server"
Text="Profile" />

<br />

<asp:HyperLink
NavigateUrl="StudentList.aspx"
runat="server"
Text="Student List" />

<br /><br />

<asp:Button
ID="btnLogout"
runat="server"
Text="Logout"
OnClick="btnLogout_Click"/>

</form>
</body>
</html>
