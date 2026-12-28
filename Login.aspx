<%@ Page Language="C#" AutoEventWireup="true" Inherits="PayrollWebApp.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">

    <title>Sign In - Vighnesh Payroll Systems</title>

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0" />

    <link href="Content/site.css?v=14.8" rel="stylesheet" />
<script src="Content/theme.js?v=14.8"></script>

</head>

<body class="pg-login">

    <form id="loginForm" runat="server"><button type="button" class="theme-toggle theme-float" data-theme-toggle aria-label="Switch light or dark theme"></button>

        <div class="login-container">

            <h2>Existing User Sign In</h2>

            <asp:Panel ID="pnlCredentials" runat="server">

            <div class="form-group">

                <label for="txtUsername">
                    Username
                </label>

                <input type="text"
                       id="txtUsername"
                       runat="server"
                       autocomplete="username" />

            </div>

            <div class="form-group">

                <label for="txtPassword">
                    Password
                </label>

                <input type="password"
                       id="txtPassword"
                       runat="server"
                       autocomplete="current-password" />

            </div>

            <div class="form-group">

                <asp:Button
                    ID="loginSubmitButton"
                    runat="server"
                    Text="Sign In"
                    CssClass="login-button"
                    OnClick="btnLogin_Click" />

            </div>


            <div class="signup-divider"><span>New user?</span></div>

            <a class="signup-button" href="Signup.aspx">
                Create New Account
            </a>

            <p class="signup-note">
                New users can sign up here. Existing users should continue with the normal sign in above.
            </p>

            </asp:Panel>

            <asp:Panel ID="pnlTwoStep" runat="server" Visible="false">

                <h2 style="font-size:1.1rem;">Two-Step Verification</h2>

                <p class="signup-note">
                    Enter the 6-digit code from your authenticator app.
                    If you lost your phone, enter one of your backup codes instead.
                </p>

                <div class="form-group">
                    <label for="txtCode">Verification code</label>
                    <input type="text"
                           id="txtCode"
                           runat="server"
                           autocomplete="one-time-code"
                           inputmode="numeric"
                           maxlength="12"
                           autofocus="autofocus" />
                </div>

                <div class="form-group">
                    <asp:Button
                        ID="btnVerify"
                        runat="server"
                        Text="Verify and Sign In"
                        CssClass="login-button"
                        OnClick="btnVerify_Click" />
                </div>

                <asp:LinkButton
                    ID="btnBack2FA"
                    runat="server"
                    Text="Start over"
                    CssClass="home-link"
                    CausesValidation="false"
                    OnClick="btnBack2FA_Click" />

            </asp:Panel>

            <a class="home-link" href="index.html">← Back to Home</a>

            <asp:Label
                ID="lblSuccess"
                runat="server"
                CssClass="success-message" />

            <asp:Label
                ID="lblError"
                runat="server"
                CssClass="error-message" />

        </div>

    </form>

</body>
</html>
