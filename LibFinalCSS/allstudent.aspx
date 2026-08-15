<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel.Master" AutoEventWireup="true" CodeBehind="allstudent.aspx.cs" Inherits="LibFinalCSS.allstudent" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">


.student-list-card
{
    width:90%;
    margin:auto;
    background:white;
    padding:25px;
    border-radius:18px;
    box-shadow:0px 8px 25px rgba(0,0,0,0.15);
}



.list-title
{
    text-align:center;
    font-size:30px;
    font-weight:bold;
    color:#2563eb;
    margin-bottom:25px;
    text-transform:uppercase;
}



.student-grid
{
    width:100%;
    border-collapse:collapse;
    font-size:15px;
}



.student-grid th
{
    background:#2563eb;
    color:white;
    padding:12px;
    text-align:center;
}



.student-grid td 
{
    padding:10px;
    text-align:center;
    border-bottom:1px solid #e2e8f0;
    color:#000000;      /* Dark Black Text */
    font-weight:600;
}


.student-grid tr:nth-child(even)
{
    background:#f8fafc;
}



.student-grid tr:hover
{
    background:#dbeafe;
    transition:0.3s;
}



@media(max-width:800px)
{

    .student-list-card
    {
        width:95%;
        overflow-x:auto;
            color:#000000;   /* Dark Black text */

    }

}


</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="student-list-card">


<div class="list-title"> All Students</div>



<asp:GridView  ID="GridView1"  runat="server" CssClass="student-grid" GridLines="None"> </asp:GridView>


</div>


</asp:Content>