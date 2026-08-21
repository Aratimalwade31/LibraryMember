<%@ Page Title="" Language="C#" MasterPageFile="~/Member.Master" AutoEventWireup="true" CodeBehind="RequestBook.aspx.cs" Inherits="F_Project.RequestBook" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
                          <div class="container" style="margin-top: 70px">
<div class="row">
    <div class="col-md-12">
        <h2 style="text-align: center">Request Books</h2>
    </div>
</div>
<div class="row">
    <div class="col-md-3"></div>
    <div class="col-md-6">

        <div class="form-group">
    <label>BookID: <span style="color: red">*</span></label>
    <asp:TextBox runat="server" CssClass="form-control" ID="txtBookID"></asp:TextBox>
</div>
        <div class="form-group">
            <label>Title: <span style="color: red">*</span></label>
            <asp:TextBox runat="server" CssClass="form-control" ID="txtTitle"></asp:TextBox>
        </div>
         <div class="form-group">
     <label>Author: <span style="color: red">*</span></label>
     <asp:TextBox runat="server" CssClass="form-control" ID="TextBox1"></asp:TextBox>
 </div>
         <div class="form-group">
     <label>Language: <span style="color: red">*</span></label>
     <asp:TextBox runat="server" CssClass="form-control" ID="TextBox2"></asp:TextBox>
 </div>
         
        <div>
            <asp:Button OnClientClick="return valid()" OnClick="btnSubmitRequest_Click" runat="server" ID="btnSubmitRequest" Text="Submit Request" CssClass="btn btn-primary" />

        </div>
    </div>
</div>
         </div>
</asp:Content>
