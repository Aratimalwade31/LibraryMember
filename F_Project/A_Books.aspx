<%@ Page Title="" Language="C#" MasterPageFile="~/Addmin.Master" AutoEventWireup="true" CodeBehind="A_Books.aspx.cs" Inherits="F_Project.A_Books" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
            <div class="container" style="margin-top: 70px">
<div class="row">
    <div class="col-md-12">
        <h2 style="text-align: center">Add Books</h2>
    </div>
</div>
<div class="row">
    <div class="col-md-3"></div>
    <div class="col-md-6">

        <div class="form-group">
            <label>Name: <span style="color: red">*</span></label>
            <asp:TextBox runat="server" CssClass="form-control" ID="txtName"></asp:TextBox>
        </div>
        <div class="form-group">
            <label>Author: <span style="color: red">*</span></label>
            <asp:TextBox runat="server"  CssClass="form-control" ID="txtAuthor"></asp:TextBox>
        </div>
        <div class="form-group">
    <label>Language: <span style="color: red">*</span></label>
       <asp:TextBox runat="server"  CssClass="form-control" ID="txtLanguage"></asp:TextBox>
     </div>
            <asp:Button OnClientClick="return valid()" OnClick="btnAddBook_Click" runat="server" ID="btnAddBook" Text="Add Book" CssClass="btn btn-primary" />

        </div>
    </div>
</div>


</asp:Content>
