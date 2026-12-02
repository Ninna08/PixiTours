<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TestBaze.aspx.cs" Inherits="PixiTours.TestBaze" %>

<!DOCTYPE html>
<html lang="sr-Latn">
<head runat="server">
    <meta charset="utf-8" />
    <title>PixiTours - Test baze</title>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Test veze sa bazom</h1>

        <asp:Button ID="btnProveri" runat="server" Text="Proveri bazu" OnClick="btnProveri_Click" />

        <p>
            <asp:Label ID="lblPoruka" runat="server"></asp:Label>
        </p>

        <asp:GridView ID="gvDestinacije" runat="server" AutoGenerateColumns="False" CellPadding="8">
            <Columns>
                <asp:BoundField DataField="Naziv" HeaderText="Destinacija" />
                <asp:BoundField DataField="Drzava" HeaderText="Država" />
                <asp:BoundField DataField="BrojPonuda" HeaderText="Broj ponuda" />
            </Columns>
        </asp:GridView>
    </form>
</body>
</html>
