// PDF-Editor.exe: the offline PDF editor for Windows in a single file.
//
//   PDF-Editor.exe [file.pdf]   open the editor, optionally with a PDF loaded. When run from
//                               anywhere but its install folder (for example Downloads), it first
//                               offers to install itself for the current user.
//   PDF-Editor.exe --install    install for the current user without asking (no admin rights needed)
//   PDF-Editor.exe --uninstall  remove it again (Settings > Apps uses this)
//
// The editor is a web page embedded in this program. A web page cannot read a file from disk by
// path, so the program writes a temporary copy of the page with the PDF embedded and opens it in an
// Edge app window. Nothing is uploaded and nothing is sent anywhere: the page itself blocks all
// network connections. Temporary copies are deleted after 12 hours.
using System;
using System.Diagnostics;
using System.IO;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Text;
using System.Windows.Forms;
using Microsoft.Win32;

[assembly: AssemblyTitle("PDF Editor")]
[assembly: AssemblyProduct("PDF Editor")]
[assembly: AssemblyDescription("Offline PDF editor. Your files never leave your computer.")]
[assembly: AssemblyCompany("Naga15")]
[assembly: AssemblyCopyright("MIT licence")]
[assembly: AssemblyVersion("1.2.1.0")]
[assembly: AssemblyFileVersion("1.2.1.0")]

static class Launcher
{
    const string AppName = "PDF Editor", ExeName = "PDF-Editor.exe", ProgId = "LocalPDFEditor.pdf";
    const string RepoUrl = "https://github.com/Naga15/pdf-editor";
    static readonly string InstallDir = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), @"Programs\PDF Editor");
    static readonly string InstalledExe = Path.Combine(InstallDir, ExeName);
    static readonly string TempDir = Path.Combine(Path.GetTempPath(), "LocalPDFEditor");

    [STAThread]
    static int Main(string[] args)
    {
        string dryRunOut = null, pdf = null;
        bool install = false, uninstall = false, quiet = false;
        foreach (string a in args)
        {
            if (a.StartsWith("--dry-run=")) dryRunOut = a.Substring(10);
            else if (a == "--install") install = true;
            else if (a == "--uninstall") uninstall = true;
            else if (a == "--quiet") quiet = true;
            else if (pdf == null && !a.StartsWith("--")) pdf = a;
        }
        try
        {
            if (uninstall) return Uninstall(quiet);
            if (install) { Install(); return 0; }

            if (dryRunOut == null && !IsInstalledCopy()) OfferInstall();

            string page = WritePage(pdf);
            if (dryRunOut != null) { File.WriteAllText(dryRunOut, page); return 0; }
            Open(page);
            return 0;
        }
        catch (Exception e)
        {
            if (dryRunOut != null) { File.WriteAllText(dryRunOut, "ERROR " + e.Message); return 1; }
            MessageBox.Show("Something went wrong.\n\n" + e.Message, AppName, MessageBoxButtons.OK, MessageBoxIcon.Error);
            return 1;
        }
    }

    // ---------- the editor page ----------

    static string EditorHtml()
    {
        using (Stream s = Assembly.GetExecutingAssembly().GetManifestResourceStream("PDF-Editor.html"))
        {
            if (s == null) throw new InvalidDataException("The editor is missing from this program. Download PDF Editor again.");
            using (var r = new StreamReader(s, Encoding.UTF8)) return r.ReadToEnd();
        }
    }

    static string WritePage(string pdf)
    {
        string html = EditorHtml();
        if (!string.IsNullOrEmpty(pdf))
        {
            pdf = Path.GetFullPath(pdf);
            byte[] bytes = File.ReadAllBytes(pdf);
            int head = html.IndexOf("</head>", StringComparison.OrdinalIgnoreCase);
            if (head < 0) throw new InvalidDataException("The editor is damaged. Download PDF Editor again.");
            var inject = new StringBuilder(bytes.Length * 4 / 3 + 512);
            inject.Append("<script>window.__PDF_PRELOAD={name:").Append(Js(Path.GetFileName(pdf)))
                  .Append(",path:").Append(Js(pdf))
                  .Append(",b64:\"").Append(Convert.ToBase64String(bytes)).Append("\"};</script>\n");
            html = html.Insert(head, inject.ToString());
        }
        Directory.CreateDirectory(TempDir);
        foreach (string old in Directory.GetFiles(TempDir, "*.html"))
        {
            try { if (File.GetLastWriteTime(old) < DateTime.Now.AddHours(-12)) File.Delete(old); } catch { }
        }
        string target = Path.Combine(TempDir, Guid.NewGuid().ToString("N").Substring(0, 12) + ".html");
        File.WriteAllText(target, html, new UTF8Encoding(false));
        return target;
    }

    static void Open(string file)
    {
        string url = new Uri(file).AbsoluteUri;
        string edge = FindEdge();
        if (edge != null)
            Process.Start(new ProcessStartInfo(edge, "--app=\"" + url + "\"") { UseShellExecute = false });
        else
            Process.Start(new ProcessStartInfo(file) { UseShellExecute = true });   // default browser
    }

    static string FindEdge()
    {
        foreach (RegistryKey hive in new[] { Registry.CurrentUser, Registry.LocalMachine })
        {
            using (RegistryKey k = hive.OpenSubKey(@"SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe"))
            {
                string p = k == null ? null : k.GetValue("") as string;
                if (!string.IsNullOrEmpty(p) && File.Exists(p)) return p;
            }
        }
        foreach (string env in new[] { "ProgramFiles(x86)", "ProgramFiles", "LOCALAPPDATA" })
        {
            string root = Environment.GetEnvironmentVariable(env);
            if (string.IsNullOrEmpty(root)) continue;
            string p = Path.Combine(root, @"Microsoft\Edge\Application\msedge.exe");
            if (File.Exists(p)) return p;
        }
        return null;
    }

    // JSON-style string literal that is also safe inside a <script> tag.
    static string Js(string s)
    {
        var sb = new StringBuilder("\"");
        foreach (char c in s)
        {
            if (c == '"' || c == '\\' || c == '<' || c == '>' || c == '&' || c < 0x20 || c > 0x7e)
                sb.AppendFormat("\\u{0:x4}", (int)c);
            else sb.Append(c);
        }
        return sb.Append('"').ToString();
    }

    // ---------- install / uninstall (current user only, no admin rights) ----------

    static bool IsInstalledCopy()
    {
        return string.Equals(Path.GetFullPath(Application.ExecutablePath), Path.GetFullPath(InstalledExe), StringComparison.OrdinalIgnoreCase);
    }

    static void OfferInstall()
    {
        bool update = File.Exists(InstalledExe);
        string text = update
            ? "PDF Editor is already installed. Replace it with this version?\n\nYes: update it.\nNo: just open this copy."
            : "Install PDF Editor on this computer?\n\n" +
              "It is added to the Start menu and to \"Open with\" for PDF files, for your account only. " +
              "No administrator rights are needed, and you can remove it in Settings > Apps.\n\n" +
              "Yes: install it.\nNo: just open it this time.";
        DialogResult r = MessageBox.Show(text, AppName, MessageBoxButtons.YesNoCancel, MessageBoxIcon.Question);
        if (r == DialogResult.Cancel) Environment.Exit(0);
        if (r == DialogResult.Yes) Install();
    }

    static void Install()
    {
        Directory.CreateDirectory(InstallDir);
        if (!IsInstalledCopy()) File.Copy(Application.ExecutablePath, InstalledExe, true);
        foreach (string old in new[] { "PDFEditor.exe", "PDF-Editor.html", "icon.ico", "uninstall.ps1" })   // left by older versions
        {
            try { File.Delete(Path.Combine(InstallDir, old)); } catch { }
        }

        try { Registry.CurrentUser.DeleteSubKeyTree(@"Software\Classes\Applications\PDFEditor.exe", false); } catch { }   // older versions' name
        string exe = InstalledExe, cmd = "\"" + exe + "\" \"%1\"", icon = "\"" + exe + "\",0";
        Set(@"Classes\" + ProgId, "", "PDF Document", "FriendlyTypeName", "PDF Document");
        Set(@"Classes\" + ProgId + @"\DefaultIcon", "", icon);
        Set(@"Classes\" + ProgId + @"\shell\open", "FriendlyAppName", AppName);
        Set(@"Classes\" + ProgId + @"\shell\open\command", "", cmd);
        Set(@"Classes\.pdf\OpenWithProgids", ProgId, "");
        Set(@"Classes\Applications\" + ExeName, "FriendlyAppName", AppName);
        Set(@"Classes\Applications\" + ExeName + @"\DefaultIcon", "", icon);
        Set(@"Classes\Applications\" + ExeName + @"\SupportedTypes", ".pdf", "");
        Set(@"Classes\Applications\" + ExeName + @"\shell\open\command", "", cmd);
        Set(@"Classes\SystemFileAssociations\.pdf\shell\EditWithPDFEditor", "", "Edit with PDF Editor", "Icon", icon);
        Set(@"Classes\SystemFileAssociations\.pdf\shell\EditWithPDFEditor\command", "", cmd);
        Set(@"LocalPDFEditor\Capabilities", "ApplicationName", AppName, "ApplicationIcon", icon,
            "ApplicationDescription", "Edit, fill and sign PDFs offline. Nothing is uploaded.");
        Set(@"LocalPDFEditor\Capabilities\FileAssociations", ".pdf", ProgId);
        Set("RegisteredApplications", AppName, @"Software\LocalPDFEditor\Capabilities");
        Set(@"Microsoft\Windows\CurrentVersion\Uninstall\LocalPDFEditor",
            "DisplayName", AppName, "DisplayIcon", exe + ",0", "DisplayVersion", "1.2.1", "Publisher", "Naga15",
            "InstallLocation", InstallDir, "URLInfoAbout", RepoUrl, "NoModify", "1", "NoRepair", "1",
            "UninstallString", "\"" + exe + "\" --uninstall", "QuietUninstallString", "\"" + exe + "\" --uninstall --quiet");

        Shortcut(Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.Programs), AppName + ".lnk"), exe, "Edit, fill and sign PDFs offline");
        Shortcut(Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.DesktopDirectory), AppName + ".lnk"), exe, "PDF Editor (offline)");
        SHChangeNotify(0x08000000, 0, IntPtr.Zero, IntPtr.Zero);   // file associations changed
    }

    static int Uninstall(bool quiet)
    {
        if (!quiet && MessageBox.Show("Remove PDF Editor from this computer?\n\nYour PDF files are not touched.", AppName,
                MessageBoxButtons.OKCancel, MessageBoxIcon.Question) != DialogResult.OK) return 1;
        RegistryKey sw = Registry.CurrentUser.OpenSubKey("Software", true);
        foreach (string k in new[] { @"Classes\" + ProgId, @"Classes\Applications\" + ExeName, @"Classes\Applications\PDFEditor.exe",
                                     @"Classes\SystemFileAssociations\.pdf\shell\EditWithPDFEditor", "LocalPDFEditor",
                                     @"Microsoft\Windows\CurrentVersion\Uninstall\LocalPDFEditor" })
        {
            try { sw.DeleteSubKeyTree(k, false); } catch { }
        }
        foreach (string[] kv in new[] { new[] { @"Classes\.pdf\OpenWithProgids", ProgId }, new[] { "RegisteredApplications", AppName } })
        {
            try { using (RegistryKey k = sw.OpenSubKey(kv[0], true)) if (k != null) k.DeleteValue(kv[1], false); } catch { }
        }
        foreach (Environment.SpecialFolder f in new[] { Environment.SpecialFolder.Programs, Environment.SpecialFolder.DesktopDirectory })
        {
            try { File.Delete(Path.Combine(Environment.GetFolderPath(f), AppName + ".lnk")); } catch { }
        }
        try { Directory.Delete(TempDir, true); } catch { }
        SHChangeNotify(0x08000000, 0, IntPtr.Zero, IntPtr.Zero);
        // This program cannot delete itself while it runs, so a hidden command removes the folder a moment later.
        if (Directory.Exists(InstallDir))
            Process.Start(new ProcessStartInfo("cmd.exe", "/c ping 127.0.0.1 -n 3 >nul & rmdir /s /q \"" + InstallDir + "\"")
                          { CreateNoWindow = true, UseShellExecute = false, WindowStyle = ProcessWindowStyle.Hidden });
        if (!quiet) MessageBox.Show("PDF Editor was removed. If it was your default PDF app, choose another one in Settings > Apps > Default apps.",
                                    AppName, MessageBoxButtons.OK, MessageBoxIcon.Information);
        return 0;
    }

    // Write values (name, value, name, value, ...) under HKEY_CURRENT_USER\Software\<path>.
    static void Set(string path, params string[] nv)
    {
        using (RegistryKey k = Registry.CurrentUser.CreateSubKey(@"Software\" + path))
            for (int i = 0; i + 1 < nv.Length; i += 2) k.SetValue(nv[i], nv[i + 1]);
    }

    static void Shortcut(string lnk, string target, string description)
    {
        Type t = Type.GetTypeFromProgID("WScript.Shell");
        object shell = Activator.CreateInstance(t);
        object s = t.InvokeMember("CreateShortcut", BindingFlags.InvokeMethod, null, shell, new object[] { lnk });
        Type st = s.GetType();
        st.InvokeMember("TargetPath", BindingFlags.SetProperty, null, s, new object[] { target });
        st.InvokeMember("WorkingDirectory", BindingFlags.SetProperty, null, s, new object[] { Path.GetDirectoryName(target) });
        st.InvokeMember("IconLocation", BindingFlags.SetProperty, null, s, new object[] { target + ",0" });
        st.InvokeMember("Description", BindingFlags.SetProperty, null, s, new object[] { description });
        st.InvokeMember("Save", BindingFlags.InvokeMethod, null, s, null);
        Marshal.FinalReleaseComObject(s); Marshal.FinalReleaseComObject(shell);
    }

    [DllImport("shell32.dll")]
    static extern void SHChangeNotify(int eventId, int flags, IntPtr item1, IntPtr item2);
}
