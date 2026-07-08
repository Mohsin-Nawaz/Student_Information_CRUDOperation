<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="StudentInfo.aspx.cs" Inherits="studentinformationCRUDOperation.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <table class="w-100">
    <tr>
        <td colspan="2" style="height: 21px">
            <asp:Label ID="lbltitle" runat="server" Text="Student Information"></asp:Label>
        </td>
        <td style="height: 21px"></td>
        <td style="height: 21px"></td>
    </tr>
    <tr>
        <td style="width: 187px">
            <asp:Label ID="lblname" runat="server" Text="Name"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="txtname" runat="server" Width="174px"></asp:TextBox>
        </td>
        <td rowspan="8">
            <asp:GridView ID="dgviewstudents" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="studentid" DataSourceID="SqlDataSource1" Height="227px" Width="599px" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                <Columns>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="studentid" HeaderText="studentid" InsertVisible="False" ReadOnly="True" SortExpression="studentid" />
                    <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                    <asp:BoundField DataField="email" HeaderText="email" SortExpression="email" />
                    <asp:BoundField DataField="gender" HeaderText="gender" SortExpression="gender" />
                    <asp:BoundField DataField="birthdate" HeaderText="birthdate" SortExpression="birthdate" DataFormatString="{0:MM/dd/yyyy}"/>
                </Columns>
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:dbCon %>" SelectCommand="SELECT * FROM [students]"></asp:SqlDataSource>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td style="width: 187px">
            <asp:Label ID="lblemail" runat="server" Text="Email"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="txtemail" runat="server" Width="173px"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td style="width: 187px">
            <asp:Label ID="lblgender" runat="server" Text="Gender"></asp:Label>
        </td>
        <td>
            <asp:DropDownList ID="ddlgender" runat="server">
                <asp:ListItem>Choose any</asp:ListItem>
                <asp:ListItem Value="Male"></asp:ListItem>
                <asp:ListItem Value="Female"></asp:ListItem>
                <asp:ListItem>others</asp:ListItem>
            </asp:DropDownList>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td style="width: 187px">
            <asp:Label ID="lbldob" runat="server" Text="Date of Birth"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="txtdob" runat="server" Width="168px" TextMode="Date"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td style="width: 187px; height: 31px;"></td>
        <td style="height: 31px">
            <asp:CheckBox ID="chkboxagree" runat="server" Text="Yes I agree!" />
            <asp:Label ID="lblmessage" runat="server"></asp:Label>
        </td>
        <td style="height: 31px"></td>
    </tr>
    <tr>
        <td style="width: 187px">
            <asp:Label ID="lblsid" runat="server" Visible="False"></asp:Label>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td style="width: 187px; height: 103px;"></td>
        <td style="height: 103px">
            <asp:Button ID="btnadd" runat="server" Text="Add" Width="66px" OnClick="btnadd_Click" />
            <asp:Button ID="btnupdate" runat="server" Text="Update" Width="64px" OnClick="btnupdate_Click" />
            <asp:Button ID="btndelete" runat="server" Text="Delete" Width="67px" OnClick="btndelete_Click" />
            <asp:Button ID="btnCancel" runat="server" Text="Cancel Operation" Width="156px" OnClick="btnCancel_Click" />
        </td>
        <td style="height: 103px"></td>
    </tr>
    <tr>
        <td style="width: 187px">&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td style="width: 187px">&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td style="width: 187px; height: 21px;"></td>
        <td style="height: 21px"></td>
        <td style="height: 21px"></td>
        <td style="height: 21px"></td>
    </tr>
    <tr>
        <td style="width: 187px">&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
</table>
    <br /><br />
</asp:Content>
