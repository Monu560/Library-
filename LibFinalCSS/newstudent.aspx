<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel.Master" AutoEventWireup="true" CodeBehind="newstudent.aspx.cs" Inherits="LibFinalCSS.newstudent" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">

    .student-title
    {
        text-align:center;
        font-size:32px;
        font-weight:bold;
        color:#2563eb;
        margin-bottom:30px;
        text-transform:uppercase;
        letter-spacing:1px;

    }


    .student-form
    {
        width:550px;
        margin:auto;
        background:white;
        padding:35px;
        border-radius:20px;
        box-shadow:0px 8px 25px rgba(0,0,0,0.15);

    }


    .student-form table
    {
        width:100%;
        border-collapse:collapse;

    }


    .student-form td
    {
        padding:12px;
        font-size:16px;
        color:#334155;
        font-weight:600;

    }


    .student-form td:first-child
    {
        width:40%;

    }


    .student-form input[type=text],
    .student-form input[type=password]
    {
        width:100%;
        padding:12px;
        border:1px solid #cbd5e1;
        border-radius:10px;
        outline:none;
        font-size:15px;
        transition:0.3s;
            height:30px;

    }


    .student-form input[type=text]:focus,
    .student-form input[type=password]:focus
    {
        border-color:#2563eb;
        box-shadow:0 0 8px rgba(37,99,235,0.4);
    }



    .submit-btn
    {
        background:#2563eb;
        color:white;
        border:none;
        padding:12px 40px;
        border-radius:25px;
        font-size:16px;
        font-weight:bold;
        cursor:pointer;
        transition:0.3s;
    }


    .submit-btn:hover
    {
        background:#1d4ed8;
        transform:scale(1.05);
        box-shadow:0px 5px 15px rgba(0,0,0,0.2);
    }



    @media(max-width:200px)
    {

        .student-form
        {
            width:50%;
            padding:20px;
        }


        .student-form td
        {
            display:block;
            width:50px;
                color:#000000;   /* Dark Black text */

        }

    }


</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="student-form">


<div class="student-title">
    New Student
</div>


<table>


<tr>
<td>Student ID</td>

<td>
<asp:Label ID="Label1" runat="server"></asp:Label>
</td>

</tr>



<tr>
<td>Name</td>

<td>
<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
</td>

</tr>



<tr>
<td>Gender</td>

<td>
<asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
</td>

</tr>



<tr>
<td>Branch</td>

<td>
<asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
</td>

</tr>



<tr>
<td>Semester</td>

<td>
<asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
</td>

</tr>



<tr>
<td>Contact No.</td>

<td>
<asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
</td>

</tr>



<tr>
<td>User Name</td>

<td>
<asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
</td>

</tr>



<tr>
<td>Password</td>

<td>
<asp:TextBox ID="TextBox7" TextMode="Password" runat="server"></asp:TextBox>
</td>

</tr>



<tr>

<td></td>

<td>
<asp:Button ID="Button1" runat="server"  Text="Submit"  CssClass="submit-btn" OnClick="Button1_Click" />

</td>

</tr>



</table>


</div>


</asp:Content>