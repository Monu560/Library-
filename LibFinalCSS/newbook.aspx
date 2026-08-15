<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel.Master" AutoEventWireup="true" CodeBehind="newbook.aspx.cs" Inherits="LibFinalCSS.newbook" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">

.book-form
{
    width:400px;
    margin:auto;
    background:white;
    padding:20px;
    border-radius:15px;
    box-shadow:0px 8px 25px rgba(0,0,0,0.15);
}


.book-title
{
    text-align:center;
    font-size:28px;
    font-weight:bold;
    color:#2563eb;
    margin-bottom:20px;
    text-transform:uppercase;
}


.book-form table
{
    width:100%;
    border-collapse:collapse;
}


.book-form td
{
    padding:8px;
    font-size:15px;
    color:#334155;
    font-weight:600;
}


.book-form td:first-child
{
    width:40%;
}


.book-form input[type=text]
{
    width:100%;
    padding:8px;
    border:1px solid #cbd5e1;
    border-radius:8px;
    outline:none;
    font-size:14px;
}


.book-form input[type=text]:focus
{
    border-color:#2563eb;
    box-shadow:0px 0px 8px rgba(37,99,235,0.4);
}



.book-btn
{
    background:#2563eb;
    color:white;
    border:none;
    padding:10px 35px;
    border-radius:20px;
    font-size:15px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}


.book-btn:hover
{
    background:#1d4ed8;
    transform:scale(1.05);
}


@media(max-width:600px)
{
    .book-form
    {
        width:90%;
    }
}


</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="book-form">


<div class="book-title"> New Books </div>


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
<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
</td>

</tr>



<tr>
<td>Author</td>

<td>
<asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
</td>

</tr>



<tr>
<td>Subject</td>

<td>
<asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
</td>

</tr>



<tr>
<td></td>

<td>
<asp:Button ID="Button1"  runat="server" Text="Submit" CssClass="book-btn" OnClick="Button1_Click" />
</td>

</tr>


</table>


</div>


</asp:Content>