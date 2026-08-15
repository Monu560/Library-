<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel.Master" AutoEventWireup="true" CodeBehind="booksubmit.aspx.cs" Inherits="LibFinalCSS.booksubmit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">


.submit-card
{
    width:450px;
    margin:auto;
    background:white;
    padding:25px;
    border-radius:18px;
    box-shadow:0px 8px 25px rgba(0,0,0,0.15);
}



.submit-title
{
    text-align:center;
    font-size:30px;
    font-weight:bold;
    color:#2563eb;
    margin-bottom:25px;
    text-transform:uppercase;
}



.submit-card table
{
    width:100%;
    border-collapse:collapse;
}



.submit-card td
{
    padding:10px;
    font-size:15px;
    color:#000000;
    font-weight:600;
    border-bottom:1px solid #e2e8f0;
}



.submit-card input[type=text]
{
    width:100%;
    padding:9px;
    border:1px solid #cbd5e1;
    border-radius:8px;
    outline:none;
}



.submit-card input[type=text]:focus
{
    border-color:#2563eb;
    box-shadow:0px 0px 8px rgba(37,99,235,0.4);
}



.search-btn
{
    background:#2563eb;
    color:white;
    border:none;
    padding:9px 25px;
    border-radius:20px;
    font-weight:bold;
    cursor:pointer;
}



.search-btn:hover
{
    background:#1d4ed8;
}



.detail-link
{
    color:#2563eb;
    text-decoration:none;
    font-weight:bold;
}



.detail-link:hover
{
    color:#1d4ed8;
    text-decoration:underline;
}



.submit-btn
{
    background:#16a34a;
    color:white;
    border:none;
    padding:10px 35px;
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
    .submit-card
    {
        width:90%;
    }
}


</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="submit-card">


<div class="submit-title">
    Book Submit
</div>



<table>


<tr>
<td>Book ID</td>

<td>

<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>

<br /><br />

<asp:Button 
ID="Button2"  runat="server" Text="Search" CssClass="search-btn" OnClick="Button2_Click" />

</td>

</tr>



<tr>
<td>Book ID</td>

<td>

<asp:Label ID="Label1" runat="server"></asp:Label>

&nbsp;

<asp:LinkButton 
ID="LinkButton1" runat="server" CssClass="detail-link" OnClick="LinkButton1_Click"> Details </asp:LinkButton>

</td>

</tr>



<tr>
<td>Student ID</td>

<td>

<asp:Label ID="Label2" runat="server"></asp:Label>

&nbsp;

<asp:LinkButton 
ID="LinkButton2" runat="server" CssClass="detail-link" OnClick="LinkButton2_Click"> Details </asp:LinkButton>

</td>

</tr>



<tr>
<td>Date of Issue</td>

<td>
<asp:Label ID="Label3" runat="server"></asp:Label>
</td>

</tr>



<tr>
<td>Date of Submit</td>

<td>
<asp:Label ID="Label4" runat="server"></asp:Label>
</td>

</tr>



<tr>

<td colspan="2" style="text-align:center;padding-top:20px;">


<asp:Button 
ID="Button1" runat="server" Text="Submit Book" CssClass="submit-btn" OnClick="Button1_Click" />


</td>

</tr>


</table>


</div>


</asp:Content>