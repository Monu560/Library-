<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel.Master" AutoEventWireup="true" CodeBehind="sprequest.aspx.cs" Inherits="LibFinalCSS.sprequest" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">


.request-card
{
    width:90%;
    margin:auto;
    background:white;
    padding:25px;
    border-radius:18px;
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



.request-grid
{
    width:100%;
    border-collapse:collapse;
    font-size:15px;
}



.request-grid th
{
    background:#2563eb;
    color:white;
    padding:12px;
    text-align:center;
}



.request-grid td
{
    padding:10px;
    text-align:center;
    color:#000000;
    font-weight:600;
    border-bottom:1px solid #e2e8f0;
}



.request-grid tr:nth-child(even)
{
    background:#f8fafc;
}



.request-grid tr:hover
{
    background:#dbeafe;
}



.request-card input[type=text]
{
    width:220px;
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



.detail-btn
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



.detail-btn:hover
{
    background:#1d4ed8;
    transform:scale(1.05);
}



@media(max-width:800px)
{

    .request-card
    {
        width:95%;
        overflow-x:auto;
    }

}



</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="request-card">


<div class="request-title">
    All Student Book Request
</div>



<asp:GridView ID="GridView1" runat="server" CssClass="request-grid" GridLines="None"> </asp:GridView>


<br />


<div style="text-align:center;font-weight:bold;color:#000000;">

Enter Request ID&nbsp;&nbsp;


<asp:TextBox ID="TextBox1" runat="server"> </asp:TextBox>


&nbsp;


<asp:Button ID="Button1"  runat="server" Text="Details" CssClass="detail-btn" OnClick="Button1_Click1" />


</div>


</div>


</asp:Content>