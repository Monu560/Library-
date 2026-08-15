<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel.Master" AutoEventWireup="true" CodeBehind="aprovedetail.aspx.cs" Inherits="LibFinalCSS.aprovedetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">


.request-detail-card
{
    width:500px;
    margin:30px auto;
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



.request-detail-card table
{
    width:100%;
    border-collapse:collapse;
}



.request-detail-card td
{
    padding:10px;
    font-size:15px;
    font-weight:600;
    color:#000000;
    border-bottom:1px solid #e2e8f0;
}



.request-detail-card td:first-child
{
    width:45%;
    color:#1e293b;
}



.request-detail-card span
{
    color:#000000;
}



.back-btn
{
    background:#2563eb;
    color:white;
    padding:9px 30px;
    border-radius:20px;
    border:none;
    font-weight:bold;
    cursor:pointer;
}



.back-btn:hover
{
    background:#1d4ed8;
}



.accept-btn
{
    background:#16a34a;
    color:white;
    border:none;
    padding:10px 18px;
    border-radius:20px;
    font-weight:bold;
    cursor:pointer;
}



.reject-btn
{
    background:#dc2626;
    color:white;
    border:none;
    padding:10px 18px;
    border-radius:20px;
    font-weight:bold;
    cursor:pointer;
}



.order-btn
{
    background:#f59e0b;
    color:white;
    border:none;
    padding:10px 18px;
    border-radius:20px;
    font-weight:bold;
    cursor:pointer;
}



.available-btn
{
    background:#2563eb;
    color:white;
    border:none;
    padding:10px 18px;
    border-radius:20px;
    font-weight:bold;
    cursor:pointer;
}



.accept-btn:hover,
.reject-btn:hover,
.order-btn:hover,
.available-btn:hover
{
    transform:scale(1.05);
}



@media(max-width:600px)
{
    .request-detail-card
    {
        width:90%;
    }
}


</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="request-detail-card">


<div class="request-title">
    Request Details
</div>


<table>


<!-- आपकी सभी Label वाली rows यहाँ रहेंगी -->


<tr>
<td>Student ID</td>
<td><asp:Label ID="Label1" runat="server"></asp:Label></td>
</tr>


<tr>
<td>Request ID</td>
<td><asp:Label ID="Label2" runat="server"></asp:Label></td>
</tr>


<tr>
<td>Book Name</td>
<td><asp:Label ID="Label3" runat="server"></asp:Label></td>
</tr>


<tr>
<td>Book Author</td>
<td><asp:Label ID="Label4" runat="server"></asp:Label></td>
</tr>


<tr>
<td>Book Subject</td>
<td><asp:Label ID="Label5" runat="server"></asp:Label></td>
</tr>


<tr>
<td>Request Date</td>
<td><asp:Label ID="Label6" runat="server"></asp:Label></td>
</tr>


<tr>
<td>Status</td>
<td><asp:Label ID="Label7" runat="server"></asp:Label></td>
</tr>


<tr>
<td colspan="2" style="text-align:center;padding-top:15px;">

<asp:LinkButton 
ID="LinkButton1" runat="server" CssClass="back-btn" OnClick="LinkButton1_Click"> Back </asp:LinkButton>

</td>
</tr>


<tr>
<td colspan="2" style="text-align:center;padding-top:20px;">


<asp:Button ID="Button1" runat="server" Text="Accept" CssClass="accept-btn" OnClick="Button1_Click" />

&nbsp;

<asp:Button ID="Button2" runat="server" Text="Reject" CssClass="reject-btn" OnClick="Button2_Click" />

&nbsp;

<asp:Button ID="Button3" runat="server" Text="Ordered" CssClass="order-btn" OnClick="Button3_Click" />

&nbsp;

<asp:Button ID="Button4" runat="server" Text="Available" CssClass="available-btn" OnClick="Button4_Click" />


</td>
</tr>


</table>


</div>


</asp:Content>