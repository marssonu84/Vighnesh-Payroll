<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HybridSetup.aspx.cs" Inherits="HybridSetup" %>
<!DOCTYPE html>
<html>
<head runat="server">
  <meta charset="utf-8"/>
  <meta name="viewport" content="width=device-width,initial-scale=1"/>
  <title>Database Configuration</title>
  <link href="Content/site.css?v=14.8" rel="stylesheet" />
<script src="Content/theme.js?v=14.8"></script>
  
</head>
<body>
<form id="f" runat="server"><header class="appbar slim"><div class="appbar-inner"><a class="app-brand" href="Dashboard.aspx"><span class="app-mark">V</span><span><strong>Vighnesh Payroll</strong><small>Administration</small></span></a><nav class="app-nav"><a href="Dashboard.aspx">&larr; Dashboard</a></nav><div class="app-user"><button type="button" class="theme-toggle" data-theme-toggle aria-label="Switch light or dark theme"></button></div></div></header>
<main class="container">
  <div class="card">
    <h1>Vighnesh Payroll Systems – Database Configuration</h1>
    <p>Choose one of the two cloud configurations. The result is saved to <strong>Database.config</strong>, encrypted with Windows DPAPI.</p>

    <div class="mode-box">
      <strong>Current connection</strong>
      <div class="hint"><asp:Label ID="lblCurrent" runat="server" Text="(loading…)" /></div>
    </div>

    <h2>1. Select configuration</h2>
    <div class="mode-box"><asp:RadioButton ID="rbSomee" runat="server" GroupName="DbMode" Text=" Cloud A – somee.com" Checked="true" AutoPostBack="true" OnCheckedChanged="Mode_Changed" /></div>
    <div class="mode-box"><asp:RadioButton ID="rbBsite" runat="server" GroupName="DbMode" Text=" Cloud B – bsite.net" AutoPostBack="true" OnCheckedChanged="Mode_Changed" /></div>

    <h2>2. Connection details</h2>
    <label class="fld">Server</label>
    <asp:TextBox ID="txtServer" runat="server" CssClass="fld-in" />
    <label class="fld">Database</label>
    <asp:TextBox ID="txtDatabase" runat="server" CssClass="fld-in" />
    <asp:Panel ID="pnlSqlLogin" runat="server">
      <label class="fld">SQL login</label>
      <asp:TextBox ID="txtUser" runat="server" CssClass="fld-in" autocomplete="off" />
      <label class="fld">Password</label>
      <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="fld-in" autocomplete="new-password" />
    </asp:Panel>

    <h2>3. Test then Apply (two separate steps)</h2>
    <div class="step-box">
      <strong>Recommended flow</strong>
      <ol style="margin:8px 0 0 18px; padding:0;">
        <li>Click <strong>Test Connection</strong> first. This only checks that the server and database are reachable. Nothing is saved.</li>
        <li>After a successful test, click <strong>Apply / Save</strong> to write the encrypted connection string to Database.config.</li>
      </ol>
    </div>

    <div style="margin:12px 0;">
      <asp:CheckBox ID="chkForce" runat="server" Text=" Force save even if no successful Test has been run (use only when packaging offline or the server is temporarily unreachable)" />
    </div>

    <asp:Button ID="btnTest" runat="server" Text="1. Test Connection" CssClass="btn-test" OnClick="btnTest_Click" />
    <asp:Button ID="btnApply" runat="server" Text="2. Apply / Save" CssClass="btn-apply" OnClick="btnApply_Click" />
    <br/><br/>
    <asp:Label ID="lblMsg" runat="server" />
    <hr/>
    <p class="hint">
      • Passwords are typed here and are never stored in the package or the source code.<br/>
      • DPAPI-encrypted values only work on the server that saved them – re-apply after moving servers.<br/>
      • First-time setup on a fresh install is allowed only from the server itself (localhost); otherwise edit Database.config by hand once.<br/>
      • Schema creation and the first administrator account are handled on <strong>Setup.aspx</strong> after a successful Apply.
    </p>
    <p><a href="Dashboard.aspx">Back to Dashboard</a> | <a href="DatabaseManager.aspx">Database Manager</a> | <a href="Setup.aspx">Schema Setup</a></p>
  </div>
</main>
</form>
</body>
</html>
