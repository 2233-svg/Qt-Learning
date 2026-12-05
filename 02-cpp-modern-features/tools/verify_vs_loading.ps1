# Run with Windows PowerShell 5.1 (the VS automation interop targets .NET Framework).
param([ValidateSet('17.0','18.0')][string]$Version = '17.0')
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
$major = [int]($Version.Split('.')[0])
$installation = & $vswhere -products '*' -version "[$major.0,$($major+1).0)" -requires Microsoft.VisualStudio.Component.VC.CoreIde -property installationPath | Select-Object -First 1
if (-not $installation) { throw "Visual Studio $Version C++ IDE was not found." }
$interop = Join-Path $installation 'Common7\IDE\PublicAssemblies\Microsoft.VisualStudio.Interop.dll'
Add-Type -Path $interop
Add-Type -ReferencedAssemblies $interop -TypeDefinition @'
using System;
using System.Collections.Generic;
public static class VsFolderCheck {
    public static void CreateNativeFolder(object solution) {
        ((EnvDTE80.Solution2)solution).AddSolutionFolder("C++11");
    }
    public static string Inspect(object solutionObject) {
        var solution = (EnvDTE.Solution)solutionObject;
        var lines = new List<string>();
        int folders = 0, projects = 0;
        foreach (EnvDTE.Project folder in solution.Projects) {
            // VS may expose its virtual Miscellaneous Files project alongside the solution.
            if (string.Equals(folder.Kind, "{66A2671D-8FB5-11D2-AA7E-00C04F688DDE}", StringComparison.OrdinalIgnoreCase))
                continue;
            if (!(folder.Object is EnvDTE80.SolutionFolder))
                throw new Exception("Not a loaded SolutionFolder: " + folder.Name + " kind=" + folder.Kind);
            ++folders;
            int children = 0;
            foreach (EnvDTE.ProjectItem item in folder.ProjectItems) {
                EnvDTE.Project project = item.SubProject;
                if (project == null || project.Object == null)
                    throw new Exception("Unloaded project under " + folder.Name + ": " + item.Name);
                ++children;
                ++projects;
            }
            lines.Add(folder.Name + ": loaded SolutionFolder, " + children + " loaded child projects");
        }
        if (folders != 5 || projects != 45)
            throw new Exception("Expected 5 folders and 45 projects, found " + folders + "/" + projects);
        lines.Add("PASS: 5 real solution folders, 45 loaded C++ projects.");
        return string.Join(Environment.NewLine, lines);
    }
}
'@
$probe = Join-Path $root "build-direct-vs\folder-probe-$Version"
New-Item -ItemType Directory -Path $probe -Force | Out-Null
$dte = New-Object -ComObject "VisualStudio.DTE.$Version"
try {
    $dte.SuppressUI = $true
    $dte.Solution.Create($probe, 'native-folder')
    [VsFolderCheck]::CreateNativeFolder($dte.Solution)
    $nativeSolution = Join-Path $probe 'native-folder.sln'
    $dte.Solution.SaveAs($nativeSolution)
    $folderLine = Get-Content -LiteralPath $nativeSolution | Where-Object { $_ -match '^Project\(' }
    Write-Output "VS $Version native folder: $folderLine"
    if ($folderLine -notmatch '2150E333-8FDC-42A3-9474-1A3956D46DE8') { throw 'Unexpected native solution folder GUID.' }
    $dte.Solution.Close($false)
    $dte.Solution.Open((Join-Path $root '02-cpp-modern-features.sln'))
    $inspection = $null
    for ($attempt = 0; $attempt -lt 30; ++$attempt) {
        try { $inspection = [VsFolderCheck]::Inspect($dte.Solution); break }
        catch { if ($attempt -eq 29) { throw }; Start-Sleep -Milliseconds 500 }
    }
    Write-Output $inspection
    $inspection | Set-Content -LiteralPath (Join-Path $probe 'loading-result.txt') -Encoding UTF8
} finally {
    $dte.Quit()
}
