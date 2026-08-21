<%@ Page Title="" Language="C#" MasterPageFile="~/Addmin.Master" AutoEventWireup="true" CodeBehind="B_Profile.aspx.cs" Inherits="F_Project.B_Profile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="container" style="margin-top: 70px">
    <div class="row">
        <div class="col-md-12">
            <h2 style="text-align: center">Book Details</h2>
        </div>
    </div>
    <div class="row">
        <div class="col-md-3"></div>
        <div class="col-md-6">

            <div class="form-group">
                <label > Book Name: <span style="color: red">*</span></label>
                <asp:TextBox Enabled="false" runat="server" CssClass="form-control" ID="txtName"></asp:TextBox>
            </div>
            <div class="form-group">
                <label >Author: <span style="color: red">*</span></label>
                <asp:TextBox runat="server" CssClass="form-control" Enabled="false" ID="txtAuthor"></asp:TextBox>
            </div>
            <div class="form-group">
                <label >Language:</label>
                <asp:TextBox runat="server" CssClass="form-control" Enabled="false" ID="txtLanguage"></asp:TextBox>
            </div>
           

        </div>
    </div>
</div>
</asp:Content>
