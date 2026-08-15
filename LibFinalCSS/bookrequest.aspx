<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel.Master" AutoEventWireup="true" CodeBehind="bookrequest.aspx.cs" Inherits="LibFinalCSS.bookrequest" %>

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
    color:#000000;   /* Dark Black text */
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


<div class="request-title"> Book Requests </div>



<asp:GridView 
    ID="GridView1" runat="server" CssClass="request-grid" GridLines="None">

</asp:GridView>


</div>


</asp:Content>