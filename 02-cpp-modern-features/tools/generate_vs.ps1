# 按题目目录生成 VS2022/v143 工程；每个项目只编译一道题。
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$vsPath = Join-Path $root 'vs'
New-Item -ItemType Directory -Path $vsPath -Force | Out-Null
function Get-ProjectGuid([string]$name) {
    $hash = [Security.Cryptography.MD5]::Create()
    try { return '{' + ([Guid]::new($hash.ComputeHash([Text.Encoding]::UTF8.GetBytes($name)))).ToString().ToUpper() + '}' }
    finally { $hash.Dispose() }
}
$solution = [Collections.Generic.List[string]]::new()
$solution.Add('Microsoft Visual Studio Solution File, Format Version 12.00')
$solution.Add('# Visual Studio Version 17')
$solution.Add('VisualStudioVersion = 17.0.31903.59')
$solution.Add('MinimumVisualStudioVersion = 10.0.40219.1')
$projects = @()
foreach ($version in @(11,14,17,20,23)) {
    $folderGuid = Get-ProjectGuid "cpp$version"
    # .sln project-type GUID for Solution Folder. The DTE Kind GUID (66A26720...)
    # is a different identifier and causes an unsupported-project migration error.
    $solution.Add("Project(`"{2150E333-8FDC-42A3-9474-1A3956D46DE8}`") = `"C++$version`", `"C++$version`", `"$folderGuid`"")
    $solution.Add('EndProject')
    foreach ($topic in Get-ChildItem -LiteralPath (Join-Path $root "cpp$version") -Directory | Sort-Object Name) {
        if (-not (Test-Path -LiteralPath (Join-Path $topic.FullName 'demo.cpp'))) { continue }
        $name = "cpp${version}_$($topic.Name)"
        $guid = Get-ProjectGuid $name
        $projects += [PSCustomObject]@{Name=$name; Guid=$guid; Folder=$folderGuid}
        $solution.Add("Project(`"{8BC9CEB8-8B4A-11D0-8D11-00A0C91BC942}`") = `"$name`", `"vs\$name.vcxproj`", `"$guid`"")
        $solution.Add('EndProject')
        $standard = switch ($version) { 11 { 'stdcpp14' } 23 { 'stdcpplatest' } default { "stdcpp$version" } }
        $items = [Collections.Generic.List[string]]::new()
        foreach ($file in Get-ChildItem -LiteralPath $topic.FullName -File | Where-Object { $_.Extension -in '.cpp','.hpp' } | Sort-Object Name) {
            $itemType = if ($file.Extension -eq '.cpp') { 'ClCompile' } else { 'ClInclude' }
            $items.Add("<$itemType Include=`"..\cpp$version\$($topic.Name)\$($file.Name)`" />")
        }
        $project = @'
<?xml version="1.0" encoding="utf-8"?>
<Project DefaultTargets="Build" xmlns="http://schemas.microsoft.com/developer/msbuild/2003">
  <ItemGroup Label="ProjectConfigurations">
    <ProjectConfiguration Include="Debug|x64"><Configuration>Debug</Configuration><Platform>x64</Platform></ProjectConfiguration>
    <ProjectConfiguration Include="Release|x64"><Configuration>Release</Configuration><Platform>x64</Platform></ProjectConfiguration>
  </ItemGroup>
  <PropertyGroup Label="Globals"><ProjectGuid>@GUID@</ProjectGuid><Keyword>Win32Proj</Keyword><ProjectName>@NAME@</ProjectName><WindowsTargetPlatformVersion>10.0</WindowsTargetPlatformVersion></PropertyGroup>
  <Import Project="$(VCTargetsPath)\Microsoft.Cpp.Default.props" />
  <PropertyGroup Label="Configuration"><ConfigurationType>Application</ConfigurationType><PlatformToolset>v143</PlatformToolset><CharacterSet>Unicode</CharacterSet><UseDebugLibraries Condition="'$(Configuration)'=='Debug'">true</UseDebugLibraries><UseDebugLibraries Condition="'$(Configuration)'!='Debug'">false</UseDebugLibraries></PropertyGroup>
  <Import Project="$(VCTargetsPath)\Microsoft.Cpp.props" />
  <PropertyGroup><OutDir>$(ProjectDir)..\build-direct-vs\$(Configuration)\</OutDir><IntDir>$(ProjectDir)..\build-direct-vs\obj\@NAME@\$(Configuration)\</IntDir></PropertyGroup>
  <ItemDefinitionGroup><ClCompile><WarningLevel>Level4</WarningLevel><ConformanceMode>true</ConformanceMode><LanguageStandard>@STANDARD@</LanguageStandard><AdditionalOptions>/utf-8 /Zc:__cplusplus %(AdditionalOptions)</AdditionalOptions><ExceptionHandling>Sync</ExceptionHandling></ClCompile><Link><SubSystem>Console</SubSystem></Link></ItemDefinitionGroup>
  <ItemDefinitionGroup Condition="'$(Configuration)'=='Debug'"><ClCompile><Optimization>Disabled</Optimization><DebugInformationFormat>ProgramDatabase</DebugInformationFormat></ClCompile><Link><GenerateDebugInformation>true</GenerateDebugInformation></Link></ItemDefinitionGroup>
  <ItemGroup>@ITEMS@<ClInclude Include="..\common\lab.hpp" /></ItemGroup>
  <Import Project="$(VCTargetsPath)\Microsoft.Cpp.targets" />
</Project>
'@
        $project = $project.Replace('@GUID@',$guid).Replace('@NAME@',$name).Replace('@STANDARD@',$standard).Replace('@ITEMS@',($items -join ''))
        [IO.File]::WriteAllText((Join-Path $vsPath "$name.vcxproj"), $project, [Text.UTF8Encoding]::new($false))
    }
}
$solution.Add('Global')
$solution.Add("`tGlobalSection(SolutionConfigurationPlatforms) = preSolution")
foreach ($configuration in @('Debug','Release')) { $solution.Add("`t`t$configuration|x64 = $configuration|x64") }
$solution.Add("`tEndGlobalSection")
$solution.Add("`tGlobalSection(ProjectConfigurationPlatforms) = postSolution")
foreach ($project in $projects) {
    foreach ($configuration in @('Debug','Release')) {
        $solution.Add("`t`t$($project.Guid).$configuration|x64.ActiveCfg = $configuration|x64")
        $solution.Add("`t`t$($project.Guid).$configuration|x64.Build.0 = $configuration|x64")
    }
}
$solution.Add("`tEndGlobalSection")
$solution.Add("`tGlobalSection(NestedProjects) = preSolution")
foreach ($project in $projects) { $solution.Add("`t`t$($project.Guid) = $($project.Folder)") }
$solution.Add("`tEndGlobalSection")
$solution.Add('EndGlobal')
[IO.File]::WriteAllLines((Join-Path $root '02-cpp-modern-features.sln'), $solution, [Text.UTF8Encoding]::new($false))
Write-Host "Generated $($projects.Count) independent VS projects."
