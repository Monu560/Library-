<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel.Master" AutoEventWireup="true" CodeBehind="detailstudent.aspx.cs" Inherits="LibFinalCSS.detailstudent" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">

.student-card
{
    width:450px;
    margin:40px auto;
    background:white;
    padding:25px;
    border-radius:18px;
    box-shadow:0px 8px 25px rgba(0,0,0,0.15);
}


.student-heading
{
    text-align:center;
    font-size:30px;
    font-weight:bold;
    color:#2563eb;
    margin-bottom:25px;
    text-transform:uppercase;
}


.student-card table
{
    width:100%;
    border-collapse:collapse;
}


.student-card td
{
    padding:10px;
    font-size:15px;
    font-weight:600;
    color:#000000;
    border-bottom:1px solid #e2e8f0;
}


.student-card td:first-child
{
    width:45%;
    color:#1e293b;
}


.student-card span
{
    color:#000000;
}



.back-button
{
    background:#2563eb;
    color:white;
    padding:10px 35px;
    border-radius:25px;
    text-decoration:none;
    font-weight:bold;
    display:inline-block;
    transition:0.3s;
}



.back-button:hover
{
    background:#1d4ed8;
    transform:scale(1.05);
}



@media(max-width:600px)
{
    .student-card
    {
        width:90%;
    }
}


</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="student-card">


<div class="student-heading">  Student Details </div>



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



<tr>
<td colspan="2" style="text-align:center;padding-top:20px;">


<asp:LinkButton  ID="LinkButton1" runat="server" CssClass="back-button" OnClick="LinkButton1_Click">

Back

</asp:LinkButton>


</td>
</tr>


</table>


</div>


</asp:Content>