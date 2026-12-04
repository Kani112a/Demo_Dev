<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="demo.Profile" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form runat="server">

<h2>Profile</h2>

Username :

<asp:Label ID="lblUser" runat="server"/>

<br /><br />

Full Name :

<asp:Label ID="lblName" runat="server"/>

<br /><br />

<asp:HyperLink
NavigateUrl="Home.aspx"
runat="server"
Text="Back"/>

</form>
</body>
</html>
