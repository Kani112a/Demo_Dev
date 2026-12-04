<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentList.aspx.cs" Inherits="demo.StudentList" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form runat="server">

<h2>Students</h2>

<asp:GridView
ID="GridView1"
runat="server"
AutoGenerateColumns="true"/>

<br />

<asp:HyperLink
NavigateUrl="Home.aspx"
runat="server"
Text="Back"/>

</form>
</body>
</html>
