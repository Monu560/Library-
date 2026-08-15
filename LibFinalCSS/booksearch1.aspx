<%@ Page Title="" Language="C#" MasterPageFile="~/StudentPanel.Master" AutoEventWireup="true" CodeBehind="booksearch1.aspx.cs" Inherits="LibFinalCSS.booksearch1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">


.book-search-card
{
    width:450px;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:18px;
    box-shadow:0px 8px 25px rgba(0,0,0,0.15);
}



.book-title
{
    text-align:center;
    font-size:30px;
    font-weight:bold;
    color:#2563eb;
    margin-bottom:25px;
    text-transform:uppercase;
}



.book-search-card table
{
    width:100%;
    border-collapse:collapse;
}



.book-search-card td
{
    padding:12px;
    font-size:15px;
    font-weight:600;
    color:#000000;
    border-bottom:1px solid #e2e8f0;
}



.book-search-card input[type=text]
{
    width:200px;
    padding:10px;
    border:1px solid #cbd5e1;
    border-radius:8px;
    outline:none;
}



.book-search-card input[type=text]:focus
{
    border-color:#2563eb;
    box-shadow:0px 0px 8px rgba(37,99,235,0.4);
}



.search-btn
{
    background:#2563eb;
    color:white;
    border:none;
    padding:10px 30px;
    border-radius:25px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}



.search-btn:hover
{
    background:#1d4ed8;
    transform:scale(1.05);
}



.book-search-card span
{
    color:#000000;
    font-weight:bold;
}



@media(max-width:600px)
{
    .book-search-card
    {
        width:90%;
    }
}


</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="book-search-card">


<div class="book-title"> Book Search </div>



<table>


<tr>

<td>
Book ID
</td>


<td>

<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>

<br /><br />

<asp:Button ID="Button1" runat="server"  Text="Search" CssClass="search-btn" OnClick="Button1_Click" />

</td>

</tr>



<tr>

<td>
Book ID
</td>

<td>
<asp:Label ID="Label1" runat="server"></asp:Label>
</td>

</tr>



<tr>

<td>
Name
</td>

<td>
<asp:Label ID="Label2" runat="server"></asp:Label>
</td>

</tr>



<tr>

<td>
Author
</td>

<td>
<asp:Label ID="Label3" runat="server"></asp:Label>
</td>

</tr>



<tr>

<td>
Subject
</td>

<td>
<asp:Label ID="Label4" runat="server"></asp:Label>
</td>

</tr>



</table>


</div>


</asp:Content>