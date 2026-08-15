<%@ Page Title="" Language="C#" MasterPageFile="~/StudentPanel.Master" AutoEventWireup="true" CodeBehind="allrequest1.aspx.cs" Inherits="LibFinalCSS.allrequest1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">


.request-list-card
{
    width:90%;
    margin:40px auto;
    background:white;
    padding:25px;
    border-radius:18px;
    box-shadow:0px 8px 25px rgba(0,0,0,0.15);
}



.request-list-title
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
    transition:0.3s;
}



.request-list-card input[type=text]
{
    width:220px;
    padding:10px;
    border-radius:8px;
    border:1px solid #cbd5e1;
    outline:none;
}



.request-list-card input[type=text]:focus
{
    border-color:#2563eb;
    box-shadow:0px 0px 8px rgba(37,99,235,0.4);
}



.delete-btn
{
    background:#dc2626;
    color:white;
    border:none;
    padding:10px 35px;
    border-radius:25px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}



.delete-btn:hover
{
    background:#b91c1c;
    transform:scale(1.05);
}



@media(max-width:800px)
{

.request-list-card
{
    width:95%;
    overflow-x:auto;
}

}


</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="request-list-card">


<div class="request-list-title"> All My Book Request Detail </div>



<asp:GridView 
ID="GridView1" runat="server" CssClass="request-grid" GridLines="None"> </asp:GridView>



<br />


<center>
    <b> Enter Request ID</b>


<br /><br />


<asp:TextBox ID="TextBox1" runat="server"> </asp:TextBox>



&nbsp;&nbsp;



<asp:Button ID="Button1" runat="server" Text="Delete" CssClass="delete-btn" OnClick="Button1_Click" />



</center>



</div>


</asp:Content>