<%@ Page Language="C#" AutoEventWireup="true" Inherits="PayrollWebApp.Register" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>User Management - Vighnesh Payroll Systems</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link href="Content/site.css?v=14.8" rel="stylesheet" />
<script src="Content/theme.js?v=14.8"></script>
</head>

<body class="pg-form">

<form id="form1" runat="server"><button type="button" class="theme-toggle theme-float" data-theme-toggle aria-label="Switch light or dark theme"></button>

    <div class="wrap">

        <div class="brand">
            <h1>Vighnesh Payroll Systems</h1>
            <p>Payroll &amp; Workforce Management</p>
        </div>

        <!-- CREATE / EDIT USER -->
        <div class="card">

            <h2>
                <asp:Literal
                    ID="litMode"
                    runat="server"
                    Text="Create User" />
            </h2>

            <div class="note">
                Administrators can create users and control exactly which
                sections and actions each Standard User can access.
            </div>

            <asp:HiddenField
                ID="hfUserID"
                runat="server" />

            <div class="grid">

                <div class="field">
                    <label>Username</label>

                    <asp:TextBox
                        ID="txtUsername"
                        runat="server"
                        MaxLength="50" />

                    <div class="help">
                        3 to 50 letters, numbers, dot, underscore or hyphen.
                    </div>
                </div>

                <div class="field">
                    <label>Access Level</label>

                    <asp:DropDownList
                        ID="ddlRole"
                        runat="server">

                        <asp:ListItem Value="User">
                            Standard User
                        </asp:ListItem>

                        <asp:ListItem Value="Admin">
                            Administrator
                        </asp:ListItem>

                    </asp:DropDownList>

                    <div class="help">
                        Administrators automatically have full access.
                    </div>
                </div>

                <div class="field">
                    <label>Password</label>

                    <asp:TextBox
                        ID="txtPassword"
                        runat="server"
                        TextMode="Password"
                        MaxLength="128" />

                    <div class="help">
                        When editing, leave blank to keep the current password.
                    </div>
                </div>

                <div class="field">
                    <label>Confirm Password</label>

                    <asp:TextBox
                        ID="txtConfirmPassword"
                        runat="server"
                        TextMode="Password"
                        MaxLength="128" />
                </div>

            </div>

            <div style="margin-top:15px">

                <asp:CheckBox
                    ID="chkActive"
                    runat="server"
                    Text=" Account Active"
                    Checked="true" />

            </div>

            <!-- PERMISSIONS -->

            <div class="permissions">

                <div class="perm-title">
                    Standard User Permissions
                </div>

                <asp:CheckBox
                    ID="chkDashboardView"
                    runat="server"
                    Text=" Dashboard: View" />

                <asp:CheckBox
                    ID="chkEmployeesView"
                    runat="server"
                    Text=" Employees: View" />

                <asp:CheckBox
                    ID="chkEmployeesEdit"
                    runat="server"
                    Text=" Employees: Add / Edit" />

                <asp:CheckBox
                    ID="chkPayrollView"
                    runat="server"
                    Text=" Payroll: View" />

                <asp:CheckBox
                    ID="chkPayrollProcess"
                    runat="server"
                    Text=" Payroll: Calculate / Save" />

                <asp:CheckBox
                    ID="chkLoansView"
                    runat="server"
                    Text=" Loans: View" />

                <asp:CheckBox
                    ID="chkLoansEdit"
                    runat="server"
                    Text=" Loans: Add / Edit" />

                <asp:CheckBox
                    ID="chkReportsView"
                    runat="server"
                    Text=" Reports: View / Download" />

                <asp:CheckBox
                    ID="chkAttendanceView"
                    runat="server"
                    Text=" Attendance: View" />

                <asp:CheckBox
                    ID="chkAttendanceImport"
                    runat="server"
                    Text=" Attendance: Import / Finalise" />

            </div>

            <!-- SAVE / CANCEL -->

            <div class="actions">

                <asp:Button
                    ID="btnSave"
                    runat="server"
                    Text="Create Account"
                    CssClass="btn"
                    OnClick="btnSave_Click" />

                <asp:Button
                    ID="btnCancel"
                    runat="server"
                    Text="Cancel Edit"
                    CssClass="btn secondary"
                    OnClick="btnCancel_Click"
                    Visible="false"
                    CausesValidation="false" />

            </div>

            <asp:Label
                ID="lblMessage"
                runat="server"
                CssClass="message error-message" />

        </div>


        <!-- EXISTING USERS -->

        <div class="card">

            <h2>Existing Users</h2>

            <div class="tablewrap">

                <asp:GridView
                    ID="gvUsers"
                    runat="server"
                    AutoGenerateColumns="False"
                    GridLines="None"
                    OnRowCommand="gvUsers_RowCommand">

                    <Columns>

                        <asp:BoundField
                            DataField="username"
                            HeaderText="Username" />

                        <asp:BoundField
                            DataField="RoleName"
                            HeaderText="Role" />

                        <asp:BoundField
                            DataField="StatusName"
                            HeaderText="Status" />

                        <asp:TemplateField HeaderText="Actions">

                            <ItemTemplate>

                                <asp:Button
                                    runat="server"
                                    Text="Edit"
                                    CssClass="btn small"
                                    CommandName="EditUser"
                                    CommandArgument='<%# Eval("id") %>'
                                    CausesValidation="false" />

                                <asp:Button
                                    runat="server"
                                    Text='<%# Convert.ToBoolean(Eval("IsActive")) ? "Deactivate" : "Activate" %>'
                                    CssClass="btn secondary small"
                                    CommandName="ToggleUser"
                                    CommandArgument='<%# Eval("id") %>'
                                    CausesValidation="false" />

                                <asp:Button
                                    runat="server"
                                    Text="Delete"
                                    CssClass="btn danger small"
                                    CommandName="DeleteUser"
                                    CommandArgument='<%# Eval("id") %>'
                                    CausesValidation="false"
                                    OnClientClick="return confirm('Delete this user account permanently?');" />

                            </ItemTemplate>

                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </div>


        <!-- BACK TO DASHBOARD -->

        <div class="back">
            <a href="Dashboard.aspx">← Back to Dashboard</a>
        </div>

    </div>

</form>

</body>
</html>
