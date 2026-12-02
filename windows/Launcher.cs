// PDFEditor.exe — opens a PDF in the local, offline PDF editor.
// Windows passes the PDF path as the first argument ("Open with" / default app).
// The editor is a web page, and a web page cannot read files from disk by path,
// so this writes a temporary copy of the editor with the PDF embedded in it and
// opens that in an Edge app window. Nothing is uploaded; the temp copies are
// cleaned up after 12 hours.
using System;
using System.Diagnostics;
using System.IO;
using System.Text;
using System.Windows.Forms;
using Microsoft.Win32;

static class Launcher
{
    [STAThread]
    static int Main(string[] args)
    {
        string dryRunOut = null, pdf = null;
        foreach (string a in args)
        {
            if (a.StartsWith("--dry-run=")) dryRunOut = a.Substring(10);
            else if (pdf == null) pdf = a;
        }
        try
        {
            string dir = AppDomain.CurrentDomain.BaseDirectory;
            string template = Path.Combine(dir, "PDF-Editor.html");
            if (!File.Exists(template)) throw new FileNotFoundException("The editor file is missing. Reinstall PDF Editor.", template);

            string target = template;
            if (!string.IsNullOrEmpty(pdf))
            {
                pdf = Path.GetFullPath(pdf);
                byte[] bytes = File.ReadAllBytes(pdf);
                string html = File.ReadAllText(template, Encoding.UTF8);
                int head = html.IndexOf("</head>", StringComparison.OrdinalIgnoreCase);
                if (head < 0) throw new InvalidDataException("The editor file is damaged. Reinstall PDF Editor.");

                var inject = new StringBuilder(bytes.Length * 4 / 3 + 512);
                inject.Append("<script>window.__PDF_PRELOAD={name:").Append(Js(Path.GetFileName(pdf)))
                      .Append(",path:").Append(Js(pdf))
                      .Append(",b64:\"").Append(Convert.ToBase64String(bytes)).Append("\"};</script>\n");

                string tmp = Path.Combine(Path.GetTempPath(), "LocalPDFEditor");
                Directory.CreateDirectory(tmp);
                foreach (string old in Directory.GetFiles(tmp, "*.html"))
                {
                    try { if (File.GetLastWriteTime(old) < DateTime.Now.AddHours(-12)) File.Delete(old); } catch { }
                }
                target = Path.Combine(tmp, Guid.NewGuid().ToString("N").Substring(0, 12) + ".html");
                File.WriteAllText(target, html.Insert(head, inject.ToString()), new UTF8Encoding(false));
            }

            if (dryRunOut != null) { File.WriteAllText(dryRunOut, target); return 0; }
            Open(target);
            return 0;
        }
        catch (Exception e)
        {
            if (dryRunOut != null) { File.WriteAllText(dryRunOut, "ERROR " + e.Message); return 1; }
            MessageBox.Show("Could not open the PDF.\n\n" + e.Message, "PDF Editor", MessageBoxButtons.OK, MessageBoxIcon.Error);
            return 1;
        }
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
}
