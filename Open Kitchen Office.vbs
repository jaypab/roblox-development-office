Option Explicit
Dim shell, files, base, node, server, q, code
Set shell = CreateObject("WScript.Shell")
Set files = CreateObject("Scripting.FileSystemObject")
base = files.GetParentFolderName(WScript.ScriptFullName)
node = shell.ExpandEnvironmentStrings("%ProgramFiles%") & "\nodejs\node.exe"
server = base & "\office\server.cjs"
q = Chr(34)
If Not files.FileExists(node) Or Not files.FileExists(server) Then
  MsgBox "Kitchen Office needs Node.js 24 and the office folder beside this launcher.", 48, "Kitchen Office"
  WScript.Quit 1
End If
code = shell.Run(q & node & q & " " & q & server & q & " --open", 0, True)
If code <> 0 Then
  MsgBox "Kitchen Office could not run. Check that port 43827 is free, Node.js 24 is installed and your local app data folder is writable.", 48, "Kitchen Office"
End If
