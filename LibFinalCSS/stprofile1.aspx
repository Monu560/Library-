<%@ Page Title="" Language="C#" MasterPageFile="~/StudentPanel.Master" AutoEventWireup="true" CodeBehind="stprofile1.aspx.cs" Inherits="LibFinalCSS.stprofile1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">

.profile-card
{
    width:450px;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:20px;
    box-shadow:0px 8px 25px rgba(0,0,0,0.15);
}



.profile-title
{
    text-align:center;
    font-size:30px;
    font-weight:bold;
    color:#2563eb;
    margin-bottom:25px;
    text-transform:uppercase;
}



.profile-card table
{
    width:100%;
    border-collapse:collapse;
}



.profile-card td
{
    padding:12px;
    font-size:15px;
    font-weight:600;
    color:#000000;
    border-bottom:1px solid #e2e8f0;
}



.profile-card td:first-child
{
    width:45%;
    color:#1e293b;
}



.profile-card span
{
    color:#000000;
}



@media(max-width:600px)
{
    .profile-card
    {
        width:90%;
    }
}


</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="profile-card">


<div class="profile-title">
    Profile Page
</div>



<table>


<tr>
<td>Student ID</td>
<td>
<asp:Label ID="Label1" runat="server"></asp:Label>
</td>
</tr>


<tr>
<td>Name</td>
<td>
<asp:Label ID="Label2" runat="server"></asp:Label>
</td>
</tr>


<tr>
<td>Gender</td>
<td>
<asp:Label ID="Label3" runat="server"></asp:Label>
</td>
</tr>


<tr>
<td>Branch</td>
<td>
<asp:Label ID="Label4" runat="server"></asp:Label>
</td>
</tr>


<tr>
<td>Semester</td>
<td>
<asp:Label ID="Label5" runat="server"></asp:Label>
</td>
</tr>


<tr>
<td>Contact No.</td>
<td>
<asp:Label ID="Label6" runat="server"></asp:Label>
</td>
</tr>


<tr>
<td>User Name</td>
<td>
<asp:Label ID="Label7" runat="server"></asp:Label>
</td>
</tr>


<tr>
<td>Password</td>
<td>
<asp:Label ID="Label8" runat="server"></asp:Label>
</td>
</tr>


</table>


</div>


</asp:Content>