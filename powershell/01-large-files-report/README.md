# Large files report

## What it does
Finds all files larger than a minimum size in a folder and its subfolders, sorts them from largest to smallest, and exports the list to a CSV file. 

## How to run
Just run the script from the Powershell CLI.

```powershell
./Get-LargeFiles.ps1
```

## Variables
- $Folder: the folder that has the files to be analyzed.
- $MinSize: minimum file size.
- $outputFile: where the CSV is saved.

## Example output
```
"Name"	"Length"	"FullName"	"LastWriteTime"
"catalogo-antes-c183.db"	"1496862720"	"/home/user/catalogo/catalogo-antes-c183.db"	"11/29/2026 5:22:11 PM"
"catalogo.db"	"1496862720"	"/home/user/catalogo/catalogo.db"	"12/1/2026 9:48:24 AM"
```

## What I learned
How to script in Powershell.
Variables in PS. A wrong property name (lenght) gives no error: the filter just returns nothing.
Export to CSV file.

