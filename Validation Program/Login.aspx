<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="SampleWebformApp.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        #form1 {
            width: 400px;
            margin: 50px auto;
            padding: 30px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        h1 {
            color: #333;
            margin-bottom: 30px;
        }

        p {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }

        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .aspNetButton {
            padding: 10px 20px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-right: 10px;
        }

        .aspNetButton:hover {
            background-color: #45a049;
        }

        .validation {
            color: red;
            font-size: 0.9em;
        }

        #lbl {
            display: block;
            margin: 30px auto;
            padding: 20px;
            background-color: YellowGreen;
            color: white;
            font-weight: bold;
            text-align: center;
            border-radius: 10px;
            width: 355px;
            height: auto;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div style="text-align: center">
            <h1>LOGIN PAGE</h1>

        </div>
    <p>
        Email_Id:
    <asp:TextBox ID="txtemail" runat="server">  </asp:TextBox>
        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtemail"
            ErrorMessage="Email is required." ForeColor="Red" Display="Dynamic" />
        <asp:RegularExpressionValidator
            ID="revEmail"
            runat="server"
            ControlToValidate="txtemail"
            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
            ErrorMessage="Please enter a valid email address."
            ForeColor="Red"
            Display="Dynamic" />
        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtemail"
    ErrorMessage="Email is required." ForeColor="Red" Display="Dynamic" />
        

    </p>
    <p>
        UserPassword:
    <asp:TextBox ID="txtpassword" runat="server" MinLength="8" TextMode="Password" Visible="True"></asp:TextBox>
        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtpassword"
    ErrorMessage="Password is required." ForeColor="Red" Display="Dynamic" />
    </p>
    <asp:Button ID="btnshow" runat="server" Height="39px" Text="SHOW" Width="81px" OnClick="btnshow_Click" />
    
    <asp:Button ID="btnback" runat="server" Height="39px" Text="Back" Width="81px" OnClick="btnback_Click" CausesValidation="False"/>
        <br />
        <br />
        <asp:Label ID="lbl" runat="server" Height="226px" Width="355px" BackColor="YellowGreen"></asp:Label>
    </form>
    
    

</body>
</html>
