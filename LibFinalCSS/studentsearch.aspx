<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel.Master" AutoEventWireup="true" CodeBehind="studentsearch.aspx.cs" Inherits="LibFinalCSS.studentsearchaspx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">


.search-card
{
    width:500px;
    margin:auto;
    background:white;
    padding:25px;
    border-radius:18px;
    box-shadow:0px 8px 25px rgba(0,0,0,0.15);
}



.search-title
{
    text-align:center;
    font-size:28px;
    font-weight:bold;
    color:#2563eb;
    margin-bottom:25px;
    text-transform:uppercase;
}



.search-card table
{
    width:100%;
    border-collapse:collapse;
}



.search-card td
{
    padding:8px;
    font-size:15px;
    color:#334155;
    font-weight:600;
    border-bottom:1px solid #e2e8f0;
        color:#000000;   /* Dark Black text */

}



.search-card input[type=text]
{
    width:60%;
    padding:9px;
    border:1px solid #cbd5e1;
    border-radius:8px;
    outline:none;
}



.search-card input[type=text]:focus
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
    transition:0.3s;
}



.search-btn:hover
{
    background:#1d4ed8;
    transform:scale(1.05);
}



.delete-btn
{
    background:#dc2626;
    color:white;
    border:none;
    padding:10px 35px;
    border-radius:20px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}



.delete-btn:hover
{
    background:#b91c1c;
    transform:scale(1.05);
}



.search-card span
{
    color:#2563eb;
    font-weight:bold;
}



@media(max-width:600px)
{
    .search-card
    {
        width:90%;
    }
}



</style>

</asp:Content>




<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="search-card">


<div class="search-title">
    Student Search
</div>



<table>


<tr>

<td>Student ID</td>

<td>

<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>


<asp:Button 
ID="Button1" 
runat="server" 
Text="Search"
CssClass="search-btn"
OnClick="Button1_Click" />

</td>

</tr>



<tr>
<td>Student ID</td>

<td>
<asp:Label ID="Label1" runat="server"></asp:Label>
</td>

</tr>



<tr>
<td>Name</td>

<td>
<asp:Label ID="Label2" runat="server"></asp:Label>
</td>

</tr>



<tr>
<td>Gender</td>

<td>
<asp:Label ID="Label3" runat="server"></asp:Label>
</td>

</tr>



<tr>
<td>Branch</td>

<td>
<asp:Label ID="Label4" runat="server"></asp:Label>
</td>

</tr>



<tr>
<td>Semester</td>

<td>
<asp:Label ID="Label5" runat="server"></asp:Label>
</td>

</tr>



<tr>
<td>Contact No.</td>

<td>
<asp:Label ID="Label6" runat="server"></asp:Label>
</td>

</tr>



<tr>

<td colspan="2" style="text-align:center;padding-top:20px;">


<asp:Button 
ID="Button2" 
runat="server" 
Text="Delete"
CssClass="delete-btn"
OnClick="Button2_Click" />


</td>

</tr>


</table>


</div>


</asp:Content>