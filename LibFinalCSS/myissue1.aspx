<%@ Page Title="" Language="C#" MasterPageFile="~/StudentPanel.Master" AutoEventWireup="true" CodeBehind="myissue1.aspx.cs" Inherits="LibFinalCSS.myissue1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">


.issue-card
{
    width:90%;
    margin:40px auto;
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



.issue-grid
{
    width:100%;
    border-collapse:collapse;
    font-size:15px;
}



.issue-grid th
{
    background:#2563eb;
    color:white;
    padding:12px;
    text-align:center;
}



.issue-grid td
{
    padding:10px;
    text-align:center;
    color:#000000;
    font-weight:600;
    border-bottom:1px solid #e2e8f0;
}



.issue-grid tr:nth-child(even)
{
    background:#f8fafc;
}



.issue-grid tr:hover
{
    background:#dbeafe;
    transition:0.3s;
}



@media(max-width:800px)
{

.issue-card
{
    width:95%;
    overflow-x:auto;
}

}


</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="issue-card">


<div class="issue-title"> My Book Issues </div>



<asp:GridView ID="GridView1" runat="server" CssClass="issue-grid" GridLines="None"> </asp:GridView>

</div>


</asp:Content>