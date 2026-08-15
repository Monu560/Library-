<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel.Master" AutoEventWireup="true" CodeBehind="bookissue.aspx.cs" Inherits="LibFinalCSS.bookissue" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">


.issue-card
{
    width:450px;
    margin:auto;
    background:white;
    padding:25px;
    border-radius:18px;
    box-shadow:0px 8px 25px rgba(0,0,0,0.15);
}



.issue-title
{
    text-align:center;
    font-size:30px;
    font-weight:bold;
    color:#2563eb;
    margin-bottom:25px;
    text-transform:uppercase;
}



.issue-card table
{
    width:100%;
    border-collapse:collapse;
}



.issue-card td
{
    padding:10px;
    font-size:15px;
    font-weight:600;
    color:#334155;
    border-bottom:1px solid #e2e8f0;
}



.issue-card td:first-child
{
    width:45%;
}



.issue-card input[type=text]
{
    width:100%;
    padding:9px;
    border:1px solid #cbd5e1;
    border-radius:8px;
    outline:none;
}



.issue-card input[type=text]:focus
{
    border-color:#2563eb;
    box-shadow:0px 0px 8px rgba(37,99,235,0.4);
}



.issue-card span
{
    color:#2563eb;
    font-weight:bold;
}



.submit-btn
{
    background:#2563eb;
    color:white;
    border:none;
    padding:10px 40px;
    border-radius:25px;
    font-size:15px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}



.submit-btn:hover
{
    background:#1d4ed8;
    transform:scale(1.05);
}



@media(max-width:600px)
{

    .issue-card
    {
        width:90%;
    }

}


</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="issue-card">


<div class="issue-title"> Book Issue </div>



<table>


<tr>

<td>Book ID</td>

<td>
<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
</td>

</tr>



<tr>

<td>Student ID</td>

<td>
<asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
</td>

</tr>



<tr>

<td>Date of Issue</td>

<td>
<asp:Label ID="Label1" runat="server"></asp:Label>
</td>

</tr>



<tr>

<td>Date of Submit</td>

<td>
<asp:Label ID="Label2" runat="server"></asp:Label>
</td>

</tr>



<tr>

<td colspan="2" style="text-align:center;padding-top:20px;">

<asp:Button  ID="Button1" runat="server" Text="Submit" CssClass="submit-btn" OnClick="Button1_Click" />

</td>

</tr>


</table>


</div>


</asp:Content>