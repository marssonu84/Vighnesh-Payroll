<%@ Page Title="New User Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="NewUserDashboard.aspx.cs" Inherits="PayrollWebApp.NewUserDashboard" %>

<asp:Content ID="c1" ContentPlaceHolderID="PageTitleSlot" runat="server">Welcome</asp:Content>

<asp:Content ID="c2" ContentPlaceHolderID="PageBodySlot" runat="server">
<!-- V14.8 New User Dashboard template -->
<div class="welcome-wrap">
  <div class="dash-hero">
    <div class="dash-hero-text">
      <span class="eyebrow">Vighnesh Payroll Systems</span>
      <h1>Welcome, <asp:Label ID="lblUsername" runat="server" /></h1>
      <p>Your account has been created successfully.</p>
    </div>
    <div class="dash-hero-meta"><span class="hero-badge">Awaiting access</span></div>
  </div>

  <div class="card">
    <div class="section-heading"><div><span class="eyebrow dark">GETTING STARTED</span><h2>Three steps to your workspace</h2></div></div>
    <ol class="steps">
      <li class="step done"><i>1</i><div><b>Account created</b><span>You are signed in and your profile is ready.</span></div></li>
      <li class="step current"><i>2</i><div><b>Administrator assigns access</b><span>Your account does not automatically receive payroll or employee records. An administrator chooses the modules and actions you can use.</span></div></li>
      <li class="step"><i>3</i><div><b>Your dashboard unlocks</b><span>Once permissions are assigned, your normal dashboard and permitted menu items appear.</span></div></li>
    </ol>
    <div class="welcome-actions">
      <asp:Button ID="btnRefresh" runat="server" Text="Check My Access" CssClass="btn" OnClick="btnRefresh_Click" />
      <span class="note">Already told an administrator? Tap the button to refresh your access.</span>
    </div>
  </div>
</div>
</asp:Content>
