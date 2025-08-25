<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="User_Validation.aspx.cs" Inherits="SampleWebformApp.User_Validation" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        form {
            width: 400px;
            margin: 50px auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        h1 {
            text-align: center;
            color: #007BFF;
            margin-bottom: 30px;
        }

        p {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 5px;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .validation-error {
            color: red;
            font-size: 0.9em;
            margin-top: 5px;
            display: block;
        }

        .button-group {
            text-align: center;
            margin-top: 20px;
        }

            .button-group input[type="submit"],
            .button-group input[type="button"] {
                background-color: #007BFF;
                color: white;
                border: none;
                padding: 10px 20px;
                margin: 0 10px;
                border-radius: 4px;
                cursor: pointer;
            }

                .button-group input[type="submit"]:hover,
                .button-group input[type="button"]:hover {
                    background-color: #0056b3;
                }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <div>
            <h1 class="auto-style1">Registration Page</h1>

        </div>
        <p>
            UserName:
            <asp:TextBox ID="txtname" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtname"
                ErrorMessage="uasername is required." ForeColor="Red" Display="Dynamic" />
        </p>
        <p>
            UserPassword:
            <asp:TextBox ID="txtpassword" runat="server" MinLength="8" TextMode="Password" Visible="True"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtpassword"
                ErrorMessage="Password is required." ForeColor="Red" Display="Dynamic" />
            <asp:RegularExpressionValidator
                ID="RegularExpressionValidator1"
                runat="server"
                ControlToValidate="txtpassword"
                ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                ErrorMessage="Please enter a valid password ."
                ForeColor="Red"
                Display="Dynamic" />
        </p>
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

        </p>
        <p>
            Age:
            <asp:TextBox ID="txtage" runat="server">
            </asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtAge"
                ErrorMessage="Age is required." ForeColor="Red" Display="Dynamic" />
            <asp:RangeValidator ID="rvAge" runat="server" ControlToValidate="txtAge"
                MinimumValue="19" MaximumValue="50" Type="Integer"
                ErrorMessage="Age should be between 19 and 50." ForeColor="Red" Display="Dynamic" />
        </p>
        <asp:Button ID="btnsubmit" runat="server" Height="39px" Text="SAVE" Width="81px" OnClick="btnsubmit_Click" />
        <asp:Button ID="btnlogin" runat="server" Height="39px" Text="LOGIN" Width="81px" OnClick="btnLogin_Click" CausesValidation="False" />
        <br />
        <br />
        <asp:Label ID="lbl" runat="server" Height="24px" Width="250px" BackColor="YellowGreen"></asp:Label>
    </form>
</body>
</html>
