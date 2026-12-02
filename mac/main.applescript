-- PDF Editor.app: double-click opens an empty editor; dropping or opening
-- PDFs ("Open With", default app) opens each one in the editor.

on launchEditor(args)
	set helper to (POSIX path of (path to me)) & "Contents/Resources/open-pdf.sh"
	do shell script "/bin/bash " & quoted form of helper & args & " > /dev/null 2>&1 &"
end launchEditor

on run
	launchEditor("")
end run

on open theFiles
	repeat with f in theFiles
		launchEditor(" " & quoted form of (POSIX path of f))
	end repeat
end open
