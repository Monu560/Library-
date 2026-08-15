<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel.Master" AutoEventWireup="true" CodeBehind="allbook.aspx.cs" Inherits="LibFinalCSS.allbook" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">


.book-list-card
{
    width:90%;
    margin:auto;
    background:white;
    padding:25px;
    border-radius:18px;
    box-shadow:0px 8px 25px rgba(0,0,0,0.15);
}



.book-list-title
{
    text-align:center;
    font-size:30px;
    font-weight:bold;
    color:#2563eb;
    margin-bottom:25px;
    text-transform:uppercase;
}



.book-grid
{
    width:100%;
    border-collapse:collapse;
    font-size:15px;
}



.book-grid th
{
    background:#2563eb;
    color:white;
    padding:12px;
    text-align:center;
}



.book-grid td
{
    padding:10px;
    text-align:center;
    color:#000000;      /* Dark Black Text */
    font-weight:600;
    border-bottom:1px solid #e2e8f0;
}



.book-grid tr:nth-child(even)
{
    background:#f8fafc;
}



.book-grid tr:hover
{
    background:#dbeafe;
    transition:0.3s;
}



@media(max-width:800px)
{

    .book-list-card
    {
        width:95%;
        overflow-x:auto;

    }

}



</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="book-list-card">


<div class="book-list-title"> All Books </div>



<asp:GridView ID="GridView1"  runat="server" CssClass="book-grid" GridLines="None"> </asp:GridView>


</div>


</asp:Content>