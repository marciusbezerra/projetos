<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true"
    CodeFile="status.aspx.cs" Inherits="Default2" Title="ASP.NET Project - Status" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ConteudoPrincipal" runat="Server">
    <br />
    <asp:LinkButton ID="lbNovo" runat="server" OnClick="lbNovo_Click">Criar novo status...</asp:LinkButton><br />
    <br />
    <asp:GridView ID="gvStatus" runat="server" AutoGenerateColumns="False" DataKeyNames="id"
        DataSourceID="ods" CellPadding="4" ForeColor="#333333" GridLines="None" OnRowDeleting="gvStatus_RowDeleting" OnDataBound="gvStatus_DataBound" EmptyDataText="Nenhum registro encontrado">
        <Columns>
            <asp:TemplateField ShowHeader="False">
                <EditItemTemplate>
                    <asp:ImageButton ID="lnkSalvar" runat="server" CausesValidation="True" CommandName="Update"
                        ImageUrl="~/images/salvar.gif" ToolTip="Salvar" />
                    <asp:ImageButton ID="lnkCancelar" runat="server" CausesValidation="False" CommandName="Cancel"
                        ImageUrl="~/images/cancelar.gif" ToolTip="Cancelar" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:ImageButton ID="lnkEditar" runat="server" CausesValidation="False" CommandName="Edit"
                        ImageUrl="~/images/editar.gif" ToolTip="Modificar" Visible='<%# Convert.ToInt32(Eval("id"))>6 ? true : false  %>' />
                    <asp:ImageButton ID="lnkDelete" runat="server" CausesValidation="False" CommandName="Delete"
                        ImageUrl="~/images/excluir.gif" ToolTip="Excluir" Visible='<%# Convert.ToInt32(Eval("id"))>6 ? true : false %>' OnClientClick="javascript:return confirm('Deseja excluir este status?\nTodas as tarefas com este status serão abortadas.');" />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Descri&#231;&#227;o" SortExpression="descricao">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("descricao") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="lbDescricao" runat="server" Text='<%# Bind("descricao") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
        <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
        <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
        <EditRowStyle BackColor="#999999" />
        <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
        <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
        <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
        <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
    </asp:GridView>
    <asp:Label ID="lbErro" runat="server" ForeColor="Red"></asp:Label>
    <asp:ObjectDataSource ID="ods" runat="server" DeleteMethod="Delete" InsertMethod="Insert"
        OldValuesParameterFormatString="original_{0}" SelectMethod="GetData" TypeName="dsTableAdapters.StatusTableAdapter"
        UpdateMethod="Update">
        <DeleteParameters>
            <asp:Parameter Name="Original_id" Type="Int32" />
        </DeleteParameters>
        <UpdateParameters>
            <asp:Parameter Name="descricao" Type="String" />
            <asp:Parameter Name="Original_id" Type="Int32" />
        </UpdateParameters>
        <InsertParameters>
            <asp:Parameter Name="descricao" Type="String" />
        </InsertParameters>
    </asp:ObjectDataSource>
    &nbsp;
</asp:Content>
