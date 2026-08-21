<%@ Page Title="" Language="C#" MasterPageFile="~/Member.Master" AutoEventWireup="true" CodeBehind="BookProfile.aspx.cs" Inherits="F_Project.BookProfile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
          <div class="container" style="margin-top:100px">
    <h1 class="my-3" style="text-align: center">Book List</h1>
    <div class="row">
        <div class="col-md-2">
        </div>
        <div class="col-md-6">
            <div class="table-responsive">
            <asp:GridView ID="gvdata" CssClass="table table-striped" runat="server" AutoGenerateColumns="false" EmptyDataText="No data found">
                <Columns>
                    <asp:TemplateField HeaderText="Book ID">
                        <ItemTemplate>
                            <asp:Label ID="lblid" runat="server" Text='<%# Eval("BookID") %>'></asp:Label>
                        </ItemTemplate>
                     
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Book Name" ItemStyle-Width="150">
                        <ItemTemplate>
                            <asp:Label ID="lblTitle" runat="server" Text='<%# Eval("Title") %>'></asp:Label>
                        </ItemTemplate>

                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Author Name" ItemStyle-Width="150">
                        <ItemTemplate>
                            <asp:Label ID="lblAuthor" runat="server" Text='<%# Eval("Author") %>'></asp:Label>
                        </ItemTemplate>

                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Language" ItemStyle-Width="150">
                        <ItemTemplate>
                            <asp:Label ID="lblLanguage" runat="server" Text='<%# Eval("Language") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                   <asp:TemplateField HeaderText="Request For Book ">

                     <ItemTemplate>
                      <a class="btn btn-primary" href='RequestBook.aspx?id=<%# Eval("BookID")%>'>Request Book</a>
                   </ItemTemplate>
                           </asp:TemplateField>
                </Columns>
            </asp:GridView>
                </div>
        </div>
    </div>
</div>
</asp:Content>
