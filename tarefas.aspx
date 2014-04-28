<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true"
    CodeFile="tarefas.aspx.cs" Inherits="tarefas" Title="ASP.NET Project - Tarefas" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ConteudoPrincipal" runat="Server">
    <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
        <ProgressTemplate>
            <strong><span style="font-size: 10pt; background-color: #ffff00">Aguarde processando...</span></strong>
        </ProgressTemplate>
    </asp:UpdateProgress>
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <br />
            <asp:LinkButton ID="lbNovo" runat="server" OnClick="lbNovo_Click">Criar nova tarefa...</asp:LinkButton><br />
            <br />
            <fieldset>
                <table>
                    <tr>
                        <td>
                            Projeto:
                        </td>
                        <td>
                            Status:
                        </td>
                        <td>
                            Somente tarefas:
                        </td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            <asp:DropDownList ID="dpProjeto" runat="server" AppendDataBoundItems="True" AutoPostBack="true"
                                DataSourceID="odsProjetos" DataTextField="descricao" DataValueField="id">
                                <asp:ListItem Value="0">(Todos)</asp:ListItem>
                            </asp:DropDownList>
                            <asp:ObjectDataSource ID="odsProjetos" runat="server" DeleteMethod="Delete" InsertMethod="Insert"
                                OldValuesParameterFormatString="original_{0}" SelectMethod="GetDataOrderByDescricaoAtivos"
                                TypeName="dsTableAdapters.ProjetosTableAdapter" UpdateMethod="Update">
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
                        </td>
                        <td>
                            &nbsp;<asp:CheckBoxList ID="ckStatus" runat="server" AutoPostBack="True" DataSourceID="odsStatus"
                                DataTextField="Descricao" DataValueField="id"
                                RepeatColumns="3">
                            </asp:CheckBoxList>
                            <asp:ObjectDataSource ID="odsStatus" runat="server" DeleteMethod="Delete" InsertMethod="Insert"
                                OldValuesParameterFormatString="original_{0}" SelectMethod="GetData" TypeName="dsTableAdapters.StatusTableAdapter"
                                UpdateMethod="Update">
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
                        </td>
                        <td>
                            <select id="cbFixa" runat="server">
                                <option value="1">Fixas</option>
                                <option selected="selected" value="0">Não Fixas</option>
                            </select>
                        </td>
                        <td>
                            <asp:Button ID="btConsultar" runat="server" Text="Consultar" 
                                onclick="btConsultar_Click" /></td>
                    </tr>
                </table>
                <br />
                <div id="Livres">
                    <asp:CheckBox ID="ckLivres" runat="server" AutoPostBack="true" Checked="True"
                        Text="Somente livres de pendências" />
                </div>
            </fieldset>
            <br />
            <asp:GridView ID="gvTarefas" runat="server" AutoGenerateColumns="False" DataKeyNames="id"
                CellPadding="4" ForeColor="#333333" GridLines="None" OnRowUpdating="gvTarefas_RowUpdating"
                OnRowEditing="gvTarefas_RowEditing" OnRowCancelingEdit="gvTarefas_RowCancelingEdit"
                OnRowDeleting="gvTarefas_RowDeleting" OnRowDataBound="gvTarefas_RowDataBound"
                EmptyDataText="Nenhum registro encontrado">
                <Columns>
                    <asp:TemplateField ShowHeader="False">
                        <ItemTemplate>
                            <asp:ImageButton ID="lnkDelete" runat="server" CausesValidation="False" CommandName="Delete"
                                ImageUrl="~/images/excluir.gif" ToolTip="Excluir" OnClientClick="javascript:return confirm('Deseja excluir esta tarefa?\nVocê pode também marcá-la como Abortada, ou em Stand By.');" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField ShowHeader="False" SortExpression="Prioridade">
                        <ItemTemplate>
                            <asp:Image ID="Image1" ImageUrl='<%# Util.GetDescricaoPrioridade(Eval("Prioridade"), true) %>'
                                ToolTip='<%# Util.GetDescricaoPrioridade(Eval("Prioridade"), false) %>' runat="server" />
                            <asp:HiddenField ID="Pri" runat="server" Value='<%# Eval("Prioridade") %>' />
                            <asp:HiddenField ID="Dt" runat="server" Value='<%# Eval("DataConclusao") %>' />
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Center" />
                        <HeaderStyle HorizontalAlign="Center" />
                    </asp:TemplateField>
                    <asp:BoundField DataField="id" HeaderText="id" Visible="False" InsertVisible="False"
                        ReadOnly="True" SortExpression="id" />
                    <asp:TemplateField HeaderText="Descricao" SortExpression="Descricao">
                        <ItemTemplate>
                            <asp:HyperLink ID="lnkDescricao" runat="server" NavigateUrl='<%# Eval("id", "~/edit_tarefa.aspx?id={0}") %>'
                                Text='<%# Bind("Descricao") %>'></asp:HyperLink>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Data" HeaderText="Data" SortExpression="Data" ReadOnly="True"
                        DataFormatString="{0:dd/MM/yyyy}" HtmlEncode="False">
                        <ItemStyle HorizontalAlign="Center" />
                        <HeaderStyle HorizontalAlign="Center" />
                    </asp:BoundField>
                    <asp:BoundField DataField="DataConclusao" HeaderText="Prazo/Conclus&#227;o" SortExpression="DataConclusao"
                        ReadOnly="True" DataFormatString="{0:dd/MM/yyyy}" HtmlEncode="False">
                        <ItemStyle HorizontalAlign="Center" />
                        <HeaderStyle HorizontalAlign="Center" />
                    </asp:BoundField>
                    <asp:TemplateField HeaderText="Projeto" SortExpression="Projeto">
                        <ItemTemplate>
                            <asp:Label ID="Label1" runat="server" Text='<%# Util.GetDescricaoProjeto(Eval("Projeto")) %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Status" SortExpression="Status">
                        <EditItemTemplate>
                            <asp:DropDownList ID="dpStatus" runat="server" AppendDataBoundItems="True" DataSourceID="odsStatus"
                                DataTextField="Descricao" DataValueField="id" SelectedValue='<%# Bind("Status") %>'>
                                <asp:ListItem Selected="True" Value="0">Nenhum</asp:ListItem>
                            </asp:DropDownList>
                            <asp:ObjectDataSource ID="odsStatus" runat="server" DeleteMethod="Delete" InsertMethod="Insert"
                                OldValuesParameterFormatString="original_{0}" SelectMethod="GetData" TypeName="dsTableAdapters.StatusTableAdapter"
                                UpdateMethod="Update">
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
                            <asp:ImageButton ID="lnkSalvar" runat="server" CausesValidation="True" CommandName="Update"
                                ImageUrl="~/images/salvar.gif" ToolTip="Salvar" />
                            <asp:ImageButton ID="lnkCancelar" runat="server" CausesValidation="False" CommandName="Cancel"
                                ImageUrl="~/images/cancelar.gif" ToolTip="Cancelar" />
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:LinkButton ID="lnkEdit" runat="server" CausesValidation="False" CommandName="Edit"
                                Text='<%# Util.GetDescricaoStatus(Eval("Status")) %>'></asp:LinkButton>
                            <asp:HiddenField ID="St" runat="server" Value='<%# Eval("Status") %>' />
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Center" />
                        <HeaderStyle HorizontalAlign="Center" />
                    </asp:TemplateField>
                    <asp:TemplateField ShowHeader="False">
                        <ItemTemplate>
                            <asp:HyperLink ID="lnkDependencias" runat="server" NavigateUrl='<%# Eval("id", "~/dependencias.aspx?id={0}") %>'>
                                <asp:Image ID="Image2" ImageUrl="~/images/ir.gif" ToolTip="Ver Dependências" runat="server" /></asp:HyperLink>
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
            <asp:Label ID="lbErro" runat="server" ForeColor="Red"></asp:Label>
        </ContentTemplate>
    </asp:UpdatePanel>
</asp:Content>
