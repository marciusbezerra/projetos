<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true"
    CodeFile="projetos.aspx.cs" Inherits="Default2" Title="ASP.NET Project - Projetos" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ConteudoPrincipal" runat="Server">
    <br />
    <asp:LinkButton ID="lbNovo" runat="server" OnClick="lbNovo_Click">Criar novo projeto...</asp:LinkButton><br />
    <br />
    <asp:GridView ID="gvProjetos" runat="server" AutoGenerateColumns="False" DataKeyNames="id"
        DataSourceID="ods" CellPadding="4" ForeColor="#333333" GridLines="None" OnDataBound="gvProjetos_DataBound" OnRowDeleting="gvProjetos_RowDeleting" EmptyDataText="Nenhum registro encontrado">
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
                        ImageUrl="~/images/editar.gif" ToolTip="Modificar" />
                    <asp:ImageButton ID="lnkDelete" runat="server" CausesValidation="False" CommandName="Delete"
                        ImageUrl="~/images/excluir.gif" ToolTip="Excluir" OnClientClick="javascript:return confirm('Deseja excluir este projeto?\nTodas as suas tarefas serão setadas como órfãs.');" />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Descri&#231;&#227;o" SortExpression="descricao">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("descricao") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("descricao") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Status" SortExpression="Status">
                <EditItemTemplate>
                    <asp:DropDownList ID="dpStatus" runat="server" AppendDataBoundItems="True" DataSourceID="odsStatus"
                        DataTextField="Descricao" DataValueField="id" SelectedValue='<%# Bind("status") %>'>
                        <asp:ListItem Selected="True" Value="0">Nenhum</asp:ListItem>
                    </asp:DropDownList><asp:ObjectDataSource ID="odsStatus" runat="server" DeleteMethod="Delete"
                        InsertMethod="Insert" OldValuesParameterFormatString="original_{0}" SelectMethod="GetData"
                        TypeName="dsTableAdapters.StatusTableAdapter" UpdateMethod="Update">
                        <DeleteParameters>
                            <asp:Parameter Name="Original_id" Type="Int32" />
                        </DeleteParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="Descricao" Type="String" />
                            <asp:Parameter Name="Original_id" Type="Int32" />
                        </UpdateParameters>
                        <InsertParameters>
                            <asp:Parameter Name="Descricao" Type="String" />
                        </InsertParameters>
                    </asp:ObjectDataSource>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="lbStatus" runat="server"
                        Text='<%# Util.GetDescricaoStatus(Eval("status")) %>'></asp:Label>
                </ItemTemplate>
                <ItemStyle HorizontalAlign="Center" />
                <HeaderStyle HorizontalAlign="Center" />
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
        OldValuesParameterFormatString="original_{0}" SelectMethod="GetData" TypeName="dsTableAdapters.ProjetosTableAdapter"
        UpdateMethod="Update">
        <DeleteParameters>
            <asp:Parameter Name="Original_id" Type="Int32" />
        </DeleteParameters>
        <UpdateParameters>
            <asp:Parameter Name="descricao" Type="String" />
            <asp:Parameter Name="status" Type="Int32" />
            <asp:Parameter Name="Original_id" Type="Int32" />
        </UpdateParameters>
        <InsertParameters>
            <asp:Parameter Name="descricao" Type="String" />
            <asp:Parameter Name="status" Type="Int32" />
        </InsertParameters>
    </asp:ObjectDataSource>
    &nbsp;
</asp:Content>
