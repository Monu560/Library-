<%@ Page Title="" Language="C#" MasterPageFile="~/StudentPanel.Master" AutoEventWireup="true" CodeBehind="strequest1.aspx.cs" Inherits="LibFinalCSS.strequest1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">


.request-card
{
    width:500px;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:20px;
    box-shadow:0px 8px 25px rgba(0,0,0,0.15);
}



.request-title
{
    text-align:center;
    font-size:30px;
    font-weight:bold;
    color:#2563eb;
    margin-bottom:25px;
    text-transform:uppercase;
}



.request-card table
{
    width:100%;
    border-collapse:collapse;
}



.request-card td
{
    padding:12px;
    font-size:15px;
    font-weight:600;
    color:#000000;
    border-bottom:1px solid #e2e8f0;
}



.request-card input[type=text]
{
    width:230px;
    padding:10px;
    border:1px solid #cbd5e1;
    border-radius:8px;
    outline:none;
}



.request-card input[type=text]:focus
{
    border-color:#2563eb;
    box-shadow:0px 0px 8px rgba(37,99,235,0.4);
}



.request-card span
{
    color:#000000;
    font-weight:bold;
}



.submit-btn
{
    background:#16a34a;
    color:white;
    border:none;
    padding:10px 40px;
    border-radius:25px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}



.submit-btn:hover
{
    background:#15803d;
    transform:scale(1.05);
}



@media(max-width:600px)
{

.request-card
{
    width:90%;
}

}


</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="request-card">


<div class="request-title">
    Book Request Form
</div>



<table>


<tr>
<td>Student ID</td>

<td>
<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
</td>

</tr>



<tr>
<td>Request ID</td>

<td>
<asp:Label ID="Label1" runat="server"></asp:Label>
</td>

</tr>



<tr>
<td>Book Name</td>

<td>
<asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
</td>

</tr>



<tr>
<td>Book Author</td>

<td>
<asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
</td>

</tr>



<tr>
<td>Book Subject</td>

<td>
<asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
</td>

</tr>



<tr>
<td>Request Date</td>

<td>
<asp:Label ID="Label2" runat="server"></asp:Label>
</td>

</tr>



<tr>

<td colspan="2" style="text-align:center;padding-top:20px;">


<asp:Button ID="Button1" runat="server" Text="Submit" CssClass="submit-btn" OnClick="Button1_Click" />

</td>

</tr>



</table>


</div>


</asp:Content>