<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel.Master" AutoEventWireup="true" CodeBehind="detailbook.aspx.cs" Inherits="LibFinalCSS.detailbook" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">


.book-detail-card
{
    width:430px;
    margin:auto;
    background:white;
    padding:25px;
    border-radius:18px;
    box-shadow:0px 8px 25px rgba(0,0,0,0.15);
}



.book-detail-title
{
    text-align:center;
    font-size:30px;
    font-weight:bold;
    color:#2563eb;
    margin-bottom:25px;
    text-transform:uppercase;
}



.book-detail-card table
{
    width:100%;
    border-collapse:collapse;
}



.book-detail-card td
{
    padding:12px;
    font-size:15px;
    font-weight:600;
    color:#000000;
    border-bottom:1px solid #e2e8f0;
}



.book-detail-card td:first-child
{
    width:45%;
    color:#1e293b;
}



.book-detail-card span
{
    color:#2563eb;
    font-weight:bold;
}



.back-btn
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



.back-btn:hover
{
    background:#1d4ed8;
    transform:scale(1.05);
}



@media(max-width:600px)
{
    .book-detail-card
    {
        width:90%;
    }
}


</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="book-detail-card">


<div class="book-detail-title">
    Book Details
</div>



<table>


<tr>
<td>Book ID</td>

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
<td>Author</td>

<td>
<asp:Label ID="Label3" runat="server"></asp:Label>
</td>

</tr>



<tr>
<td>Subject</td>

<td>
<asp:Label ID="Label4" runat="server"></asp:Label>
</td>

</tr>



<tr>

<td colspan="2" style="text-align:center;padding-top:20px;">


<asp:LinkButton ID="LinkButton1" runat="server" CssClass="back-btn" OnClick="LinkButton1_Click">

Back

</asp:LinkButton>


</td>

</tr>


</table>


</div>


</asp:Content>