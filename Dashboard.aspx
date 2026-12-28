<%@ Page Title="Control Centre" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="PayrollWebApp.Dashboard" %>
<asp:Content ID="c1" ContentPlaceHolderID="PageTitleSlot" runat="server">Control Centre</asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="PageBodySlot" runat="server">

<!-- V14.8 Dashboard template -->
<div class="dash-hero">
  <div class="dash-hero-text">
    <span class="eyebrow">Vighnesh Payroll Systems · Control Centre</span>
    <h1><asp:Label ID="lblEntityName" runat="server" /></h1>
    <p><asp:Label ID="lblEntityType" runat="server" /> · Workforce, attendance and payroll operations</p>
  </div>
  <div class="dash-hero-meta">
    <span class="hero-badge">Active Entity</span>
    <span class="hero-month"><asp:Label ID="lblMonth" runat="server" /></span>
  </div>
</div>

<asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="message error"><asp:Label ID="lblError" runat="server" /></asp:Panel>

<asp:Panel ID="pnlDashboard" runat="server">

  <!-- KPI row -->
  <div class="kpi-row">
    <div class="kpi kpi-blue"><span class="kpi-label">Active Employees</span><b class="kpi-value"><asp:Label ID="lblEmployees" runat="server" /></b><small>Current entity</small></div>
    <div class="kpi kpi-teal"><span class="kpi-label">Branches / Units</span><b class="kpi-value"><asp:Label ID="lblBranches" runat="server" /></b><small>Active operating units</small></div>
    <div class="kpi kpi-indigo"><span class="kpi-label">Gross Salary</span><b class="kpi-value">₹<asp:Label ID="lblGross" runat="server" /></b><small>This month, processed</small></div>
    <div class="kpi kpi-green"><span class="kpi-label">Net Pay</span><b class="kpi-value">₹<asp:Label ID="lblNet" runat="server" /></b><small>Net salary payable</small></div>
    <div class="kpi kpi-amber"><span class="kpi-label">Deductions</span><b class="kpi-value">₹<asp:Label ID="lblDeductions" runat="server" /></b><small>PF, ESI, PT &amp; others</small></div>
  </div>

  <!-- Insight row -->
  <div class="insight-row">
    <div class="card insight-card">
      <div class="section-heading"><div><span class="eyebrow dark">PAYROLL SPLIT</span><h2>Where the gross goes</h2></div></div>
      <div class="split-wrap">
        <div class="ring" id="ringNet" runat="server"><div class="ring-inner"><b><asp:Label ID="lblNetPct" runat="server" Text="0" />%</b><small>take-home</small></div></div>
        <div class="bars"><asp:Literal ID="litDeductionBars" runat="server" /></div>
      </div>
    </div>

    <div class="card insight-card">
      <div class="section-heading"><div><span class="eyebrow dark">SHORTCUTS</span><h2>Quick Actions</h2></div></div>
      <div class="action-grid">
        <a href="Employees.aspx" class="action-tile"><i>👥</i><b>Employees</b><span>Profiles, salary, bank</span></a>
        <a href="Attendance.aspx" class="action-tile"><i>🗓️</i><b>Attendance</b><span>Mark or import</span></a>
        <a href="Payroll.aspx" class="action-tile"><i>💰</i><b>Process Payroll</b><span>Earnings &amp; deductions</span></a>
        <a href="Reports.aspx" class="action-tile"><i>📄</i><b>Reports &amp; Payslips</b><span>Review and export</span></a>
      </div>
    </div>
  </div>

  <asp:Panel ID="pnlEntityOverview" runat="server" Visible="false" CssClass="card">
    <div class="section-heading"><div><span class="eyebrow dark">MASTER BRAND VIEW</span><h2>Entities</h2></div><a href="Organizations.aspx" class="text-link">Manage Entities →</a></div>
    <div class="tablewrap"><asp:GridView ID="gvEntities" runat="server" AutoGenerateColumns="true" CssClass="table" /></div>
  </asp:Panel>

  <div class="card">
    <div class="section-heading"><div><span class="eyebrow dark">ENTITY PERFORMANCE</span><h2>Branch / Unit Payroll Overview</h2></div></div>
    <div class="tablewrap"><asp:GridView ID="gvSummary" runat="server" AutoGenerateColumns="true" CssClass="table" EmptyDataText="No payroll has been processed for this month yet." /></div>
  </div>

  <asp:Panel ID="pnlDatabaseSetup" runat="server" Visible="false" CssClass="card admin-strip">
    <div><h2>Administration</h2><p class="note">Entity data stays separated while administration remains centralised.</p></div>
    <a href="Setup.aspx" class="btn">Database setup &amp; maintenance →</a>
  </asp:Panel>
</asp:Panel>
</asp:Content>
