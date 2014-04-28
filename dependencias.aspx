<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="dependencias.aspx.cs" Inherits="Default2" Title="ASP.NET Project - Dependencias de tarefas" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ConteudoPrincipal" Runat="Server">
    <br />
    Dependências da Tarefa:<br />
    <asp:Label ID="lbTarefa" runat="server" Font-Bold="True"></asp:Label><br />
    <br />
    <asp:LinkButton ID="lbNovo" runat="server" OnClick="lbNovo_Click">Criar nova dependência...</asp:LinkButton><br />
    <br />
    <asp:GridView ID="gvDependencias" runat="server" AutoGenerateColumns="False" DataKeyNames="Codigo"
        CellPadding="4" ForeColor="#333333" GridLines="None" OnRowUpdating="gvDependencias_RowUpdating"
        OnRowEditing="gvDependencias_RowEditing" OnRowCancelingEdit="gvDependencias_RowCancelingEdit" OnRowDeleting="gvDependencias_RowDeleting" EmptyDataText="Nenhum registro encontrado">
        <Columns>
            <asp:TemplateField ShowHeader="False">
                <ItemTemplate>
                    <asp:ImageButton ID="lnkDelete" runat="server" CausesValidation="False" CommandName="Delete"
                        ImageUrl="~/images/excluir.gif" ToolTip="Excluir" OnClientClick="javascript:return confirm('Deseja excluir esta depedência?');" />
                </ItemTemplate>
            </asp:TemplateField>        
            <asp:BoundField DataField="Codigo" HeaderText="Codigo" Visible="False" InsertVisible="False"
                ReadOnly="True" SortExpression="Codigo" />
            <asp:TemplateField HeaderText="Status" SortExpression="Status">
                <EditItemTemplate>
                    <asp:DropDownList ID="dpDependencia" runat="server" AppendDataBoundItems="True" DataSourceID="odsTarefas"
                        DataTextField="Descricao" DataValueField="id" SelectedValue='<%# Bind("CodDependencia") %>'>
                        <asp:ListItem Value="0">(Nova Depend&#234;ncia)</asp:ListItem>
                    </asp:DropDownList><asp:ObjectDataSource ID="odsTarefas" runat="server" OldValuesParameterFormatString="original_{0}" SelectMethod="GetDataOrderByDescricao"
                        TypeName="dsTableAdapters.TarefasTableAdapter">
                    </asp:ObjectDataSource>
                    <asp:ImageButton ID="lnkSalvar" runat="server" CausesValidation="True" CommandName="Update"
                        ImageUrl="~/images/salvar.gif" ToolTip="Salvar" />
                    <asp:ImageButton ID="lnkCancelar" runat="server" CausesValidation="False" CommandName="Cancel"
                        ImageUrl="~/images/cancelar.gif" ToolTip="Cancelar" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:LinkButton ID="lnkEdit" runat="server" CausesValidation="False" CommandName="Edit"
                        Text='<%# Util.GetDescricaoTarefa(Eval("CodDependencia")) %>'></asp:LinkButton>
                </ItemTemplate>
                <ItemStyle HorizontalAlign="Center" />
                <HeaderStyle HorizontalAlign="Center" />
            </asp:TemplateField>
        </Columns>
        <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
        <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
        <EditRowStyle BackColor="#999999" />
        <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
        <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
        <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
    </asp:GridView>
    <br />
    <asp:Label ID="lbErro" runat="server" ForeColor="Red"></asp:Label>
</asp:Content>

