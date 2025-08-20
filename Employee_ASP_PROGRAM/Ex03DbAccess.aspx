<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Ex03DbAccess.aspx.cs" Inherits="SampleWebformApp.Ex03DbAccess" %>

        <configuration>
  <connectionStrings>
    <add name="FnfTraingingConnectionString" 
         connectionString= @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=Fnftraining;Integrated Security=True;Encrypt=False"
         providerName="System.Data.SqlClient" />
  </connectionStrings>
</configuration>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
       
<head runat="server">
    <title>Employee Management</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #f0f4f8, #d9e2ec);
            margin: 0;
            padding: 20px;
        }

        form {
            max-width: 900px;
            margin: auto;
            background-color: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        h2 {
            color: #333;
            margin-bottom: 20px;
        }

        .section {
            margin-bottom: 30px;
        }

        label {
            display: block;
            margin-top: 10px;
            font-weight: bold;
            color: #444;
        }

        input[type="text"], .aspNetTextBox {
            width: 100%;
            padding: 8px;
            margin-top: 4px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .button-group {
            margin-top: 20px;
        }

        .button-group asp:Button {
            margin-right: 10px;
        }

        .aspNetButton {
            background-color: #0078D4;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .aspNetButton:hover {
            background-color: #005A9E;
        }

        .listbox-container {
            margin-bottom: 20px;
        }

        #ListBox1 {
            border: 1px solid #ccc;
            border-radius: 5px;
            padding: 8px;
            background-color: #f9f9f9;
        }

        #GridView1 {
            margin-top: 20px;
            border-collapse: collapse;
            width: 100%;
        }

        #GridView1 th, #GridView1 td {
            padding: 10px;
            text-align: left;
        }

        #GridView1 th {
            background-color: #0078D4;
            color: white;
        }

        #GridView1 tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        #GridView1 tr:hover {
            background-color: #e0e0e0;
        }
    </style>
   
</head>
<body>
    <form id="form1" runat="server">
        <div style="vertical-align: top;">
            Display the employee Dept&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <asp:ListBox ID="ListBox1" runat="server" Height="351px" Width="402px" style="margin-top: 4px"></asp:ListBox>
            &nbsp;&nbsp;&nbsp;
            <div> 

                <br />
                EmployeeName:
                <asp:TextBox ID="TextBox1" runat="server" Height="22px" Width="183px"></asp:TextBox>
                <br />
                EmployeeSalary:
                <asp:TextBox ID="TextBox2" runat="server" Height="22px" Width="164px"></asp:TextBox>
                <br />
                Employeeaddress: <asp:TextBox ID="TextBox3" runat="server" Height="26px" Width="183px"></asp:TextBox>
                <br />
                EmployeeId: <asp:TextBox ID="textEmpId" runat="server" Height="26px" Width="183px"></asp:TextBox>
                <br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <br />
                <asp:Button ID="MakeChanges" runat="server" Height="34px" OnClick="MakeChanges_Click" Text="Add" Width="110px" style="color: #FF0000" />

            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="Button1" runat="server" Height="33px" OnClick="Button1_Click" style="text-align: justify; margin-top: 0px" Text="Delete" Width="113px" />
&nbsp;&nbsp;&nbsp;
                <asp:Button ID="Button2" runat="server" Height="29px" OnClick="Button2_Click" Text="Update" Width="101px" />
&nbsp;&nbsp;&nbsp;
                <asp:Button ID="Button4" runat="server" OnClick="Button4_Click" Text="GetAll" Width="83px" />
                &nbsp;&nbsp;&nbsp;
                <asp:Button ID="Button5" runat="server" OnClick="Button5_Click" Text="Getemp" />
                <br />
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#CC9966" BorderStyle="None" BorderWidth="1px" CellPadding="4" Height="189px"  style="margin-right: 0px" Width="602px">
                    <Columns>
                        <asp:BoundField DataField="EmpName" HeaderText="EmpName" />
                        <asp:BoundField DataField="EmpSalary" HeaderText="EmpSalary" />
                        <asp:BoundField DataField="EmpAddress" HeaderText="EmpAddress" />
                        <asp:BoundField DataField="DepId" HeaderText="DepId" />
                        <asp:BoundField DataField="EmpId" HeaderText="EmpId" />

                    </Columns>
                    <FooterStyle BackColor="#FFFFCC" ForeColor="#330099" />
                    <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="#FFFFCC" />
                    <PagerStyle BackColor="#FFFFCC" ForeColor="#330099" HorizontalAlign="Center" />
                    <RowStyle BackColor="White" ForeColor="#330099" />
                    <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="#663399" />
                    <SortedAscendingCellStyle BackColor="#FEFCEB" />
                    <SortedAscendingHeaderStyle BackColor="#AF0101" />
                    <SortedDescendingCellStyle BackColor="#F6F0C0" />
                    <SortedDescendingHeaderStyle BackColor="#7E0000" />
                </asp:GridView>
                <br />

            </div>
        </div>
    </form>
</body>
</html>
