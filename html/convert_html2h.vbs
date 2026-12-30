Set objArgs = Wscript.Arguments
If objArgs.Count = 0 Then
    Call MsgBox("input filename.",vbOkOnly,"ERROR")
    WScript.Quit
End If

Dim inputFilename
Dim outputFilename
inputFilename = Wscript.Arguments(0)
outputFilename = inputFilename & ".h"

Dim fso
Set fso = WScript.CreateObject("Scripting.FileSystemObject")
If fso.FileExists(inputFilename) = False Then
    call MsgBox("cannot open " & inputFilename, vbOkOnly,"ERROR")
    WScript.Quit
end if

Dim inputFile
Dim outputFile
Set inputFile = fso.OpenTextFile(inputFilename, 1, False, 0)
Set outputFile = fso.OpenTextFile(outputFilename, 2, True)

Do Until inputFile.AtEndOfStream
  Dim lineStr
  lineStr = inputFile.ReadLine
  If lineStr <> "" Then
      lineStr = """" & Trim(lineStr) & "\n"""
      outputFile.WriteLine lineStr
  End If
Loop

inputFile.Close
outputFile.Close