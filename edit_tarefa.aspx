<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true"
    CodeFile="edit_tarefa.aspx.cs" Inherits="Default2" Title="ASP.NET Project - Tarefas (Modificar)"
     ValidateRequest="false" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ConteudoPrincipal" runat="Server">
    &nbsp;<br />
    <table id="ctl00_ConteudoPrincipal_DetailsView1" border="0" cellpadding="4" cellspacing="0"
        style="width: 125px; color: #333333; border-collapse: collapse; height: 50px">
        <tr>
            <td style="font-weight: bold; background-color: #e9ecf1">
                Descrição</td>
            <td>
                <input id="txDescricao" title="Descrição" runat="server" /></td>
        </tr>
        <tr>
            <td style="font-weight: bold; background-color: #e9ecf1">
                Data</td>
            <td>
                <asp:TextBox ID="txData" runat="server"></asp:TextBox>
                <cc1:MaskedEditExtender ID="MaskedEditExtender1" runat="server" TargetControlID="txData"
                    Mask="99/99/9999" MaskType="Date" UserDateFormat="DayMonthYear" InputDirection="RightToLeft">
                </cc1:MaskedEditExtender>
            </td>
        </tr>
        <tr>
            <td style="font-weight: bold; background-color: #e9ecf1">
                Obs</td>
            <td>
                <textarea id="txObs" runat="server" style="width: 617px; height: 387px"></textarea>
            </td>
        </tr>
        <tr>
            <td style="font-weight: bold; background-color: #e9ecf1">
                Projeto</td>
            <td>
                <asp:DropDownList ID="dpProjeto" runat="server" AppendDataBoundItems="True" DataSourceID="odsProjetos"
                    DataTextField="descricao" DataValueField="id">
                    <asp:ListItem Value="0">Nenhum</asp:ListItem>
                </asp:DropDownList><asp:ObjectDataSource ID="odsProjetos" runat="server" DeleteMethod="Delete"
                    InsertMethod="Insert" OldValuesParameterFormatString="original_{0}" SelectMethod="GetDataOrderByDescricao"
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
        </tr>
        <tr>
            <td style="font-weight: bold; background-color: #e9ecf1">
                Status</td>
            <td>
                <asp:DropDownList ID="dpStatus" runat="server" AppendDataBoundItems="True"
                    DataSourceID="odsStatus" DataTextField="Descricao" DataValueField="id" OnSelectedIndexChanged="dpStatus_SelectedIndexChanged">
                    <asp:ListItem Value="0">Nenhum</asp:ListItem>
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
            </td>
        </tr>
        <tr>
            <td style="font-weight: bold; background-color: #e9ecf1">
                Conclusão/Prazo</td>
            <td>
                <asp:TextBox ID="txConclusao" runat="server"></asp:TextBox>&nbsp;
                <cc1:MaskedEditExtender ID="MaskedEditExtender2" runat="server" TargetControlID="txConclusao"
                    Mask="99/99/9999" MaskType="Date" UserDateFormat="DayMonthYear" InputDirection="RightToLeft">
                </cc1:MaskedEditExtender>
            </td>
        </tr>
        <tr>
            <td style="font-weight: bold; background-color: #e9ecf1">
                Modificou</td>
            <td>
                <asp:Label ID="lbUsuario" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td style="font-weight: bold; background-color: #e9ecf1">
                Modificação</td>
            <td>
                <asp:Label ID="lbDtModificacao" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td style="font-weight: bold; background-color: #e9ecf1">
                Prioridade</td>
            <td>
                <asp:DropDownList ID="dpPrioridade" runat="server">
                    <asp:ListItem Value="0">Nenhum</asp:ListItem>
                    <asp:ListItem Value="1">Urgente</asp:ListItem>
                    <asp:ListItem Value="2">Importante</asp:ListItem>
                    <asp:ListItem Value="3">Casual</asp:ListItem>
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td style="font-weight: bold; background-color: #e9ecf1">
                Privativa</td>
            <td>
                <span title="Privativa">
                    <input id="ckPrivativa" checked="checked" type="checkbox" runat="server" /></span></td>
        </tr>
        <tr>
            <td style="font-weight: bold; background-color: #e9ecf1">
                Fixa</td>
            <td>
                <span title="Fixa">
                    <input id="ckFixa" type="checkbox" runat="server" /></span></td>
        </tr>        
        <tr style="font-weight: bold; color: #284775; background-color: #e2ded6">
            <td colspan="2">
                <asp:LinkButton ID="lnkSalvar" runat="server" OnClick="lnkSalvar_Click">Salvar</asp:LinkButton>
                <asp:LinkButton ID="lnkCancelar" runat="server" OnClick="lnkCancelar_Click">Cancelar</asp:LinkButton></td>
        </tr>
    </table>
    <asp:Label ID="lbErro" runat="server" ForeColor="Red"></asp:Label>
</asp:Content>
