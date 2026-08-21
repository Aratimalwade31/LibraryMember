<%@ Page Title="" Language="C#" MasterPageFile="~/Addmin.Master" AutoEventWireup="true" CodeBehind="ViewRequest.aspx.cs" Inherits="F_Project.ViewRequest" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
         <div class="container" style="margin-top:100px">
    <h1 class="my-3" style="text-align: center">Request List</h1>
    <div class="row">
        <div class="col-md-2">
        </div>
        <div class="col-md-8">
            <div class="table-responsive">
            <asp:GridView ID="gvdata" CssClass="table table-striped" runat="server" AutoGenerateColumns="false" EmptyDataText="No data found">
                <Columns>
                    <asp:TemplateField HeaderText="Request ID">
    <ItemTemplate>
        <asp:Label ID="lblid" runat="server" Text='<%# Eval("RequestID") %>'></asp:Label>
    </ItemTemplate>
                                            </asp:TemplateField>

                    <asp:TemplateField HeaderText="Book ID">
                        <ItemTemplate>
                            <asp:Label ID="lblid" runat="server" Text='<%# Eval("BookID") %>'></asp:Label>
                        </ItemTemplate>
                                            </asp:TemplateField>

                     
                        <asp:TemplateField HeaderText="User ID">
    <ItemTemplate>
        <asp:Label ID="lblid" runat="server" Text='<%# Eval("UserID") %>'></asp:Label>
    </ItemTemplate>
                    
              
                    </asp:TemplateField>

                     <asp:TemplateField HeaderText="Name">
     <ItemTemplate>
         <asp:Label ID="lblname" runat="server" Text='<%# Eval("Name") %>'></asp:Label>
     </ItemTemplate>
                         </asp:TemplateField>
                                   <asp:TemplateField HeaderText="Contact">
<ItemTemplate>
    <asp:Label ID="lblcontact" runat="server" Text='<%# Eval("Contact") %>'></asp:Label>
</ItemTemplate>
                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Email">
<ItemTemplate>
    <asp:Label ID="lblemail" runat="server" Text='<%# Eval("Email") %>'></asp:Label>
</ItemTemplate>
                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="City">
<ItemTemplate>
    <asp:Label ID="lblcity" runat="server" Text='<%# Eval("City") %>'></asp:Label>
</ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
                </div>
        </div>
    </div>
</div>
</asp:Content>
