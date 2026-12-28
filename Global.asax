<%@ Application Language="C#" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Web" %>
<script runat="server">
    // V14.8.1: pages that may be opened without signing in. Everything else (.aspx/.ashx) requires a
    // signed-in session, so a page that forgets to call Auth.Require*() is no longer open by default.
    // Setup.aspx and SuperAdminReset.aspx do their own stricter checks inside the page.
    private static readonly string[] PublicPages =
    {
        "~/default.aspx", "~/login.aspx", "~/register.aspx", "~/signup.aspx",
        "~/setup.aspx", "~/superadminreset.aspx"
    };

    void Application_Start(object sender, EventArgs e)
    {
        try { PayrollWebApp.StatutoryRules.Resolver = PayrollWebApp.StatutoryRulesService.Resolve; }
        catch (Exception ex)
        {
            // V14.8.1: do not fail silently. Without the resolver payroll uses built-in default rates
            // instead of the database rules, so this must be visible in the error log.
            WriteLog("Application_Start: statutory rules resolver could not be registered; built-in defaults are in use.", ex);
        }
    }

    void Application_PostAcquireRequestState(object sender, EventArgs e)
    {
        HttpContext ctx = HttpContext.Current;
        if (ctx == null || ctx.Session == null) return;

        string path = ctx.Request.AppRelativeCurrentExecutionFilePath;
        if (String.IsNullOrEmpty(path)) return;
        path = path.ToLowerInvariant();

        bool guarded = path.EndsWith(".aspx") || path.EndsWith(".ashx") || path.EndsWith(".asmx");
        if (!guarded) return;
        if (Array.IndexOf(PublicPages, path) >= 0) return;
        if (PayrollWebApp.Auth.IsLoggedIn()) return;

        ctx.Response.Redirect("~/Login.aspx", false);
        ctx.ApplicationInstance.CompleteRequest();
    }

    void Application_Error(object sender, EventArgs e)
    {
        string requestUrl = "";
        try { requestUrl = Request == null || Request.Url == null ? "" : Request.Url.ToString(); } catch { }
        WriteLog("URL: " + requestUrl, Server.GetLastError());
    }

    private static void WriteLog(string header, Exception ex)
    {
        try
        {
            string logDirectory = HttpContext.Current != null
                ? HttpContext.Current.Server.MapPath("~/App_Data/ErrorLogs")
                : System.Web.Hosting.HostingEnvironment.MapPath("~/App_Data/ErrorLogs");
            Directory.CreateDirectory(logDirectory);

            string logFile = Path.Combine(logDirectory, "runtime-errors.log");
            string entry =
                "==================================================" + Environment.NewLine +
                "UTC: " + DateTime.UtcNow.ToString("yyyy-MM-dd HH:mm:ss") + Environment.NewLine +
                header + Environment.NewLine +
                (ex == null ? "Unknown application error" : ex.ToString()) + Environment.NewLine;

            File.AppendAllText(logFile, entry);
        }
        catch
        {
            // Never allow logging failure to replace the original error response.
        }
    }
</script>
