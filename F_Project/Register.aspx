<%@ Page Title="" Language="C#" MasterPageFile="~/Member.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="F_Project.Register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container" style="margin-top: 70px">
    <div class="row">
        <div class="col-md-12">
            <h2 style="text-align: center">Register Now</h2>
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
                <label>Contact: <span style="color: red">*</span></label>
                <asp:TextBox runat="server" TextMode="Number" CssClass="form-control" ID="txtContact"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>Email:</label>
                <asp:TextBox runat="server" TextMode="Email" CssClass="form-control" ID="txtEmail"></asp:TextBox>
            </div>

            <div class="form-group">
     <label>City:</label>
     <asp:TextBox runat="server"  CssClass="form-control" ID="txtCity"></asp:TextBox>
 </div>
           
            <div class="form-group">
                <label for="pwd">Set Password: <span style="color: red">*</span></label>
                <asp:TextBox runat="server" TextMode="Password" CssClass="form-control" ID="txtPassword"></asp:TextBox>
            </div>
            <asp:Button OnClientClick="return valid()" OnClick="btnSave_Click" runat="server" ID="btnSave" Text="Register" CssClass="btn btn-primary" />

        </div>
    </div>
</div>
<script>
    function valid() {

      

    var name = document.getElementById('<%= this.txtName.ClientID %>').value;
    var email = document.getElementById('<%= this.txtEmail.ClientID %>').value;
        var phone = document.getElementById('<%= this.txtContact.ClientID %>').value;
        varcity = document.getElementById('<%= this.txtCity.ClientID %>').value;
    var password = document.getElementById('<%= this.txtPassword.ClientID %>').value;

    let mobilecon = /^\d{10}$/;
    let emailcon = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([com\co\.\in])+$/;

        if (name == "" || email == "" || phone == "" || city == "" || password=="") {
        swal("Please fill all details to proceed..!","all fileds are compulsory","error");
        return false;
    }
    //warning/error/success
    if (phone != '') {
        if (!phone.match(mobilecon)) {
            swal("Please Enter Valid Contact Number", "", "warning");
            return false;

        }
    }
    if (email != '') {
        if (!email.match(emailcon)) {
            swal("Please Enter Valid Email-Id", "", "warning");
            return false;
        }
    }

    return true;
}
</script>
</asp:Content>
