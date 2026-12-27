param([switch]$ShowWindow)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$script:AppId = '1468810'
$script:GameExe = 'guigubahuang.exe'
$script:GameProcess = 'guigubahuang'
$script:OriginalName = '鬼谷八荒'
$script:FixedName = 'TaleOfImmortal'
$script:FullyInstalled = '4'
$script:ShutdownTimeoutSeconds = 60
$script:LaunchTimeoutSeconds = 20
$script:InstanceName = 'Local\TaleOfImmortalFix'
$script:BackupFolder = Join-Path $PSScriptRoot 'Backups'

$script:Texts = @{
    tr = @{
        PathLabel              = 'Oyun klasörü:'
        Browse                 = 'Gözat...'
        Fix                    = 'Düzelt'
        Revert                 = 'Eski haline döndür'
        CloseSteam             = 'Steam''i kapat'
        OtherLanguage          = 'English'
        StatusEmpty            = 'Oyun bulunamadı. Gözat ile guigubahuang.exe dosyasını seçin.'
        StatusInvalid          = 'Bu klasörde oyun bulunamadı. guigubahuang.exe dosyasının olduğu klasörü seçin.'
        StatusNotInLibrary     = 'Bu klasör bir Steam kütüphanesinde değil (steamapps\common içinde olmalı).'
        StatusManifestMissing  = 'Steam kaydı (appmanifest_1468810.acf) bulunamadı. Hiçbir şey değiştirilmedi.'
        StatusNameMismatch     = 'Klasör adı Steam kaydındaki adla uyuşmuyor. Rehberdeki "Sorun çıkarsa" bölümüne bakın.'
        StatusNotReady         = 'Oyunun yüklemesi veya güncellemesi tamamlanmamış. Önce Steam''de tamamlayın.'
        StatusParentNotAscii   = 'Steam kütüphanesinin yolunda da İngilizce dışı harf var. Ad değiştirmek yetmez, rehberdeki ikinci çözümü kullanın.'
        StatusNeedsFix         = 'Oyun bulundu. Klasör adı düzeltilmeli.'
        StatusFixed            = 'Oyun bulundu. Klasör adı zaten düzgün.'
        Change                 = 'Yapılacak: klasör adı ve Steam kaydı  {0}  →  {1}'
        SteamOpen              = 'Steam açık. Devam etmek için kapatılması gerekiyor.'
        SteamClosing           = 'Steam''in kapanması bekleniyor...'
        SteamNotClosed         = 'Steam kapanmadı. Lütfen Steam > Çıkış ile kendiniz kapatın.'
        SteamClosed            = 'Steam kapalı.'
        GameOpen               = 'Oyun açık. Önce oyundan çıkın.'
        FixDone                = 'Tamamlandı. Steam''i açıp Oyna''ya basabilirsiniz.'
        RevertDone             = 'Klasör adı ve Steam kaydı eski haline döndürüldü.'
        ErrorSteamRunning      = 'Steam açık olduğu için işlem yapılmadı.'
        ErrorGameRunning       = 'Oyun açık olduğu için işlem yapılmadı.'
        ErrorStateChanged      = 'Klasörün durumu değişmiş, işlem yapılmadı. Yeniden deneyin.'
        ErrorTargetExists      = 'Aynı yerde yeni adla bir klasör zaten var. Hiçbir şey değiştirilmedi.'
        ErrorRenameFailed      = 'Klasörün adı değiştirilemedi. Oyun klasörünü gösteren pencereleri kapatıp yeniden deneyin. Hiçbir şey değiştirilmedi.'
        ErrorManifestFormat    = 'Steam kaydı beklenen biçimde değil. Hiçbir şey değiştirilmedi.'
        ErrorRolledBack        = 'İşlem tamamlanamadı, yapılan değişiklikler geri alındı.'
        ErrorRollbackFailed    = 'İşlem tamamlanamadı ve değişiklikler geri alınamadı. Steam''i açmayın. Steam kaydının yedeği Backups klasöründe.'
        ErrorSteamExeMissing   = 'steam.exe bulunamadı. Lütfen Steam > Çıkış ile kendiniz kapatın.'
    }
    en = @{
        PathLabel              = 'Game folder:'
        Browse                 = 'Browse...'
        Fix                    = 'Fix'
        Revert                 = 'Restore original'
        CloseSteam             = 'Close Steam'
        OtherLanguage          = 'Türkçe'
        StatusEmpty            = 'Game not found. Use Browse to select guigubahuang.exe.'
        StatusInvalid          = 'The game was not found in this folder. Select the folder that contains guigubahuang.exe.'
        StatusNotInLibrary     = 'This folder is not in a Steam library (it must be inside steamapps\common).'
        StatusManifestMissing  = 'The Steam record (appmanifest_1468810.acf) was not found. Nothing was changed.'
        StatusNameMismatch     = 'The folder name does not match the name in the Steam record. Nothing was changed.'
        StatusNotReady         = 'The game is not fully installed or updated. Finish that in Steam first.'
        StatusParentNotAscii   = 'The path of the Steam library also contains non-English letters. Renaming the game folder is not enough.'
        StatusNeedsFix         = 'Game found. The folder name needs to be fixed.'
        StatusFixed            = 'Game found. The folder name is already fine.'
        Change                 = 'Will change: folder name and Steam record  {0}  →  {1}'
        SteamOpen              = 'Steam is running. It must be closed to continue.'
        SteamClosing           = 'Waiting for Steam to close...'
        SteamNotClosed         = 'Steam did not close. Please close it yourself with Steam > Exit.'
        SteamClosed            = 'Steam is closed.'
        GameOpen               = 'The game is running. Exit the game first.'
        FixDone                = 'Done. You can open Steam and press Play.'
        RevertDone             = 'The folder name and the Steam record were restored.'
        ErrorSteamRunning      = 'Nothing was changed because Steam is running.'
        ErrorGameRunning       = 'Nothing was changed because the game is running.'
        ErrorStateChanged      = 'The folder has changed in the meantime. Nothing was changed. Try again.'
        ErrorTargetExists      = 'A folder with the new name already exists there. Nothing was changed.'
        ErrorRenameFailed      = 'The folder could not be renamed. Close any window showing the game folder and try again. Nothing was changed.'
        ErrorManifestFormat    = 'The Steam record is not in the expected format. Nothing was changed.'
        ErrorRolledBack        = 'The operation failed and the changes were undone.'
        ErrorRollbackFailed    = 'The operation failed and the changes could not be undone. Do not open Steam. A backup of the Steam record is in the Backups folder.'
        ErrorSteamExeMissing   = 'steam.exe was not found. Please close Steam yourself with Steam > Exit.'
    }
}

function Test-Ascii {
    param([string]$Text)
    return $Text -cnotmatch '[^\x20-\x7E]'
}

function Test-SteamRunning {
    return [bool](Get-Process -Name 'steam' -ErrorAction SilentlyContinue)
}

function Test-GameRunning {
    return [bool](Get-Process -Name $script:GameProcess -ErrorAction SilentlyContinue)
}

function Get-RegistryValue {
    param([string]$Key, [string]$Name)
    $item = Get-ItemProperty -LiteralPath $Key -Name $Name -ErrorAction SilentlyContinue
    if ($item) { return $item.$Name }
}

function Get-SteamPath {
    $candidates = @(
        (Get-RegistryValue 'HKCU:\Software\Valve\Steam' 'SteamPath'),
        (Get-RegistryValue 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam' 'InstallPath'),
        (Get-RegistryValue 'HKLM:\SOFTWARE\Valve\Steam' 'InstallPath')
    )
    foreach ($candidate in $candidates) {
        if ($candidate -and (Test-Path -LiteralPath $candidate -PathType Container)) {
            return [IO.Path]::GetFullPath($candidate)
        }
    }
}

function Get-LibraryPath {
    param([string]$SteamPath)
    $libraries = @($SteamPath)
    foreach ($relativePath in 'steamapps\libraryfolders.vdf', 'config\libraryfolders.vdf') {
        $file = Join-Path $SteamPath $relativePath
        if (-not (Test-Path -LiteralPath $file -PathType Leaf)) { continue }
        $content = [IO.File]::ReadAllText($file)
        foreach ($match in [regex]::Matches($content, '"(?:path|\d+)"\s+"([A-Za-z]:[^"]*)"')) {
            $libraries += $match.Groups[1].Value.Replace('\\', '\')
        }
    }
    return $libraries | Select-Object -Unique
}

function Get-ManifestValue {
    param([string]$Content, [string]$Name)
    $found = [regex]::Matches($Content, '"' + $Name + '"\s+"([^"]*)"')
    if ($found.Count -eq 1) { return $found[0].Groups[1].Value }
}

function Find-GameFolder {
    param([string]$SteamPath = (Get-SteamPath))
    if (-not $SteamPath) { return }
    foreach ($library in Get-LibraryPath $SteamPath) {
        $steamApps = [IO.Path]::Combine($library, 'steamapps')
        $manifest = [IO.Path]::Combine($steamApps, "appmanifest_$script:AppId.acf")
        if (-not [IO.File]::Exists($manifest)) { continue }
        $name = Get-ManifestValue ([IO.File]::ReadAllText($manifest)) 'installdir'
        if (-not $name) { continue }
        $folder = [IO.Path]::Combine($steamApps, 'common', $name)
        if ([IO.File]::Exists([IO.Path]::Combine($folder, $script:GameExe))) { return $folder }
    }
}

function Resolve-GameFolder {
    param([string]$Path)
    $clean = $Path.Trim().Trim('"').Trim()
    if ($clean -cnotmatch '^[A-Za-z]:[\\/]') { return }
    try {
        $full = [IO.Path]::GetFullPath($clean)
        if ([IO.Path]::GetFileName($full) -eq $script:GameExe) { $full = [IO.Path]::GetDirectoryName($full) }
        $full = $full.TrimEnd('\')
        if ([IO.File]::Exists([IO.Path]::Combine($full, $script:GameExe))) { return $full }
    }
    catch {
        return
    }
}

function Get-GameInfo {
    param([string]$Path)
    $info = [pscustomobject]@{ Status = 'Empty'; Folder = $null; Name = $null; Common = $null; Manifest = $null }
    if ([string]::IsNullOrWhiteSpace($Path)) { return $info }

    $info.Status = 'Invalid'
    $folder = Resolve-GameFolder $Path
    if (-not $folder) { return $info }

    $info.Folder = $folder
    $info.Name = [IO.Path]::GetFileName($folder)
    $info.Common = [IO.Path]::GetDirectoryName($folder)
    $info.Status = 'NotInLibrary'
    if (-not $info.Common -or [IO.Path]::GetFileName($info.Common) -ne 'common') { return $info }
    $steamApps = [IO.Path]::GetDirectoryName($info.Common)
    if (-not $steamApps -or [IO.Path]::GetFileName($steamApps) -ne 'steamapps') { return $info }

    $info.Manifest = [IO.Path]::Combine($steamApps, "appmanifest_$script:AppId.acf")
    $info.Status = 'ManifestMissing'
    if (-not [IO.File]::Exists($info.Manifest)) { return $info }

    $content = [IO.File]::ReadAllText($info.Manifest)
    if ((Get-ManifestValue $content 'installdir') -ne $info.Name) { $info.Status = 'NameMismatch' }
    elseif ((Get-ManifestValue $content 'StateFlags') -ne $script:FullyInstalled) { $info.Status = 'NotReady' }
    elseif (-not (Test-Ascii $info.Common)) { $info.Status = 'ParentNotAscii' }
    elseif (Test-Ascii $info.Name) { $info.Status = 'Fixed' }
    else { $info.Status = 'NeedsFix' }
    return $info
}

function Move-Folder {
    param([string]$Source, [string]$Destination)
    $attempts = 5
    for ($i = 1; $i -le $attempts; $i++) {
        try {
            [IO.Directory]::Move($Source, $Destination)
            return
        }
        catch {
            if ($i -eq $attempts) { throw }
            Start-Sleep -Milliseconds 300
        }
    }
}

function Assert-NothingRunning {
    if (Test-GameRunning) { throw 'ErrorGameRunning' }
    if (Test-SteamRunning) { throw 'ErrorSteamRunning' }
}

function Rename-Game {
    param([string]$Path, [string]$NewName, [string]$ExpectedStatus)

    Assert-NothingRunning
    $info = Get-GameInfo $Path
    if ($info.Status -ne $ExpectedStatus) { throw 'ErrorStateChanged' }

    $newFolder = [IO.Path]::Combine($info.Common, $NewName)
    if ([IO.Directory]::Exists($newFolder) -or [IO.File]::Exists($newFolder)) { throw 'ErrorTargetExists' }

    $originalBytes = [IO.File]::ReadAllBytes($info.Manifest)
    $content = [Text.Encoding]::UTF8.GetString($originalBytes)
    $installDir = [regex]::Match($content, '"installdir"\s+"([^"]*)"').Groups[1]
    if (-not $installDir.Success -or $installDir.Value -ne $info.Name) { throw 'ErrorManifestFormat' }
    $newContent = $content.Remove($installDir.Index, $installDir.Length).Insert($installDir.Index, $NewName)

    [void][IO.Directory]::CreateDirectory($script:BackupFolder)
    $backupName = 'appmanifest_{0}_{1:yyyyMMdd_HHmmss_fff}.acf' -f $script:AppId, (Get-Date)
    [IO.File]::WriteAllBytes([IO.Path]::Combine($script:BackupFolder, $backupName), $originalBytes)

    try { Move-Folder $info.Folder $newFolder }
    catch { throw 'ErrorRenameFailed' }

    $manifestTouched = $false
    try {
        Assert-NothingRunning
        $manifestTouched = $true
        [IO.File]::WriteAllBytes($info.Manifest, [Text.Encoding]::UTF8.GetBytes($newContent))
        $check = Get-GameInfo $newFolder
        $wantedStatus = if (Test-Ascii $NewName) { 'Fixed' } else { 'NeedsFix' }
        if ($check.Status -ne $wantedStatus) { throw 'ErrorStateChanged' }
    }
    catch {
        try {
            if ($manifestTouched -and
                [Convert]::ToBase64String([IO.File]::ReadAllBytes($info.Manifest)) -ne [Convert]::ToBase64String($originalBytes)) {
                [IO.File]::WriteAllBytes($info.Manifest, $originalBytes)
            }
            Move-Folder $newFolder $info.Folder
        }
        catch { throw 'ErrorRollbackFailed' }
        throw 'ErrorRolledBack'
    }
    return $newFolder
}

function Request-SteamExit {
    $process = Get-Process -Name 'steam' -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $process) { return }
    $steamExe = $process.Path
    if (-not $steamExe) {
        $steamPath = Get-SteamPath
        if ($steamPath) { $steamExe = Join-Path $steamPath 'steam.exe' }
    }
    if (-not $steamExe -or -not (Test-Path -LiteralPath $steamExe -PathType Leaf)) { throw 'ErrorSteamExeMissing' }
    Start-Process -FilePath $steamExe -ArgumentList '-shutdown'
}

function Get-Text {
    param([string]$Key)
    return $script:Texts[$script:Language][$Key]
}

function Get-ErrorText {
    param([string]$Message)
    if ($script:Texts[$script:Language].ContainsKey($Message)) { return Get-Text $Message }
    return $Message
}

function Update-SteamView {
    param([bool]$GameRunning, [bool]$SteamRunning)
    $ui = $script:Ui
    if (-not $SteamRunning) {
        $script:ShutdownDeadline = $null
        $script:ShutdownFailed = $false
    }
    elseif ($script:ShutdownDeadline -and (Get-Date) -gt $script:ShutdownDeadline) {
        $script:ShutdownDeadline = $null
        $script:ShutdownFailed = $true
    }

    $key = 'SteamClosed'
    if ($GameRunning) { $key = 'GameOpen' }
    elseif ($script:ShutdownDeadline) { $key = 'SteamClosing' }
    elseif ($script:ShutdownFailed) { $key = 'SteamNotClosed' }
    elseif ($SteamRunning) { $key = 'SteamOpen' }

    $ui.SteamLabel.Text = Get-Text $key
    $ui.SteamLabel.ForeColor = if ($key -eq 'SteamClosed') { [Drawing.Color]::DarkGreen } else { [Drawing.Color]::Firebrick }
    $ui.CloseSteamButton.Visible = $SteamRunning -and -not $GameRunning
    $ui.CloseSteamButton.Enabled = -not $script:ShutdownDeadline
}

function Update-View {
    $ui = $script:Ui
    $info = Get-GameInfo $ui.PathBox.Text
    $gameRunning = Test-GameRunning
    $steamRunning = Test-SteamRunning
    $ready = -not $gameRunning -and -not $steamRunning

    $ui.PathLabel.Text = Get-Text 'PathLabel'
    $ui.BrowseButton.Text = Get-Text 'Browse'
    $ui.FixButton.Text = Get-Text 'Fix'
    $ui.RevertButton.Text = Get-Text 'Revert'
    $ui.CloseSteamButton.Text = Get-Text 'CloseSteam'
    $ui.LanguageLink.Text = Get-Text 'OtherLanguage'

    $ui.StatusLabel.Text = Get-Text "Status$($info.Status)"
    $ui.StatusLabel.ForeColor = if ($info.Status -in 'NeedsFix', 'Fixed') { [Drawing.Color]::DarkGreen } else { [Drawing.Color]::Firebrick }
    $ui.ChangeLabel.Text = if ($info.Status -eq 'NeedsFix') { (Get-Text 'Change') -f $info.Name, $script:FixedName } else { '' }

    Update-SteamView $gameRunning $steamRunning
    $ui.FixButton.Enabled = $ready -and $info.Status -eq 'NeedsFix'
    $ui.RevertButton.Enabled = $ready -and $info.Status -eq 'Fixed'
}

function Show-Message {
    param([string]$Text, [Windows.Forms.MessageBoxIcon]$Icon)
    [void][Windows.Forms.MessageBox]::Show($script:Ui.Form, $Text, 'Tale of Immortal Fix', [Windows.Forms.MessageBoxButtons]::OK, $Icon)
}

function Update-ViewSafely {
    try { Update-View }
    catch {
        $script:Ui.FixButton.Enabled = $false
        $script:Ui.RevertButton.Enabled = $false
    }
}

function Invoke-UiAction {
    param([scriptblock]$Action)
    $script:Ui.Timer.Stop()
    try { & $Action }
    catch { Show-Message (Get-ErrorText $_.Exception.Message) 'Warning' }
    finally {
        Update-ViewSafely
        $script:Ui.Timer.Start()
    }
}

function Select-GameFile {
    $dialog = New-Object Windows.Forms.OpenFileDialog
    try {
        $dialog.Filter = "$script:GameExe|$script:GameExe"
        $dialog.RestoreDirectory = $true
        $current = Resolve-GameFolder $script:Ui.PathBox.Text
        if ($current) { $dialog.InitialDirectory = $current }
        if ($dialog.ShowDialog($script:Ui.Form) -eq [Windows.Forms.DialogResult]::OK) {
            $script:Ui.PathBox.Text = [IO.Path]::GetDirectoryName($dialog.FileName)
        }
    }
    finally { $dialog.Dispose() }
}

function New-Control {
    param([string]$Type, [int]$X, [int]$Y, [int]$Width, [int]$Height)
    $control = New-Object "Windows.Forms.$Type"
    $control.Location = New-Object Drawing.Point $X, $Y
    $control.Size = New-Object Drawing.Size $Width, $Height
    $script:Ui.Form.Controls.Add($control)
    return $control
}

function New-MainWindow {
    Add-Type -AssemblyName System.Windows.Forms, System.Drawing
    [Windows.Forms.Application]::EnableVisualStyles()

    $script:Language = if ([Globalization.CultureInfo]::CurrentUICulture.TwoLetterISOLanguageName -eq 'tr') { 'tr' } else { 'en' }
    $script:ShutdownDeadline = $null
    $script:ShutdownFailed = $false

    $form = New-Object Windows.Forms.Form
    $script:Ui = @{ Form = $form }
    $form.SuspendLayout()
    $form.Text = 'Tale of Immortal Fix'
    $form.Font = New-Object Drawing.Font 'Segoe UI', 9
    $form.AutoScaleDimensions = New-Object Drawing.SizeF 96, 96
    $form.AutoScaleMode = [Windows.Forms.AutoScaleMode]::Dpi
    $form.ClientSize = New-Object Drawing.Size 580, 246
    $form.FormBorderStyle = [Windows.Forms.FormBorderStyle]::FixedSingle
    $form.MaximizeBox = $false
    $form.StartPosition = [Windows.Forms.FormStartPosition]::CenterScreen

    $script:Ui.PathLabel = New-Control 'Label' 12 12 400 20
    $script:Ui.LanguageLink = New-Control 'LinkLabel' 488 12 80 20
    $script:Ui.LanguageLink.TextAlign = [Drawing.ContentAlignment]::TopRight
    $script:Ui.PathBox = New-Control 'TextBox' 12 36 460 24
    $script:Ui.BrowseButton = New-Control 'Button' 480 35 88 26
    $script:Ui.StatusLabel = New-Control 'Label' 12 70 556 36
    $script:Ui.ChangeLabel = New-Control 'Label' 12 108 556 22
    $script:Ui.SteamLabel = New-Control 'Label' 12 146 400 36
    $script:Ui.CloseSteamButton = New-Control 'Button' 428 140 140 30
    $script:Ui.FixButton = New-Control 'Button' 12 196 180 36
    $script:Ui.RevertButton = New-Control 'Button' 388 196 180 36

    $script:Ui.Timer = New-Object Windows.Forms.Timer
    $script:Ui.Timer.Interval = 1000
    $script:Ui.Timer.Add_Tick({ Update-ViewSafely })

    $script:Ui.LanguageLink.Add_LinkClicked({
            Invoke-UiAction { $script:Language = if ($script:Language -eq 'tr') { 'en' } else { 'tr' } }
        })
    $script:Ui.BrowseButton.Add_Click({ Invoke-UiAction { Select-GameFile } })
    $script:Ui.CloseSteamButton.Add_Click({
            Invoke-UiAction {
                Request-SteamExit
                $script:ShutdownFailed = $false
                $script:ShutdownDeadline = (Get-Date).AddSeconds($script:ShutdownTimeoutSeconds)
            }
        })
    $script:Ui.FixButton.Add_Click({
            Invoke-UiAction {
                $script:Ui.PathBox.Text = Rename-Game $script:Ui.PathBox.Text $script:FixedName 'NeedsFix'
                Update-View
                Show-Message (Get-Text 'FixDone') 'Information'
            }
        })
    $script:Ui.RevertButton.Add_Click({
            Invoke-UiAction {
                $script:Ui.PathBox.Text = Rename-Game $script:Ui.PathBox.Text $script:OriginalName 'Fixed'
                Update-View
                Show-Message (Get-Text 'RevertDone') 'Information'
            }
        })

    $script:Ui.PathBox.Text = [string](Find-GameFolder)
    $form.ResumeLayout($false)
    $form.PerformLayout()
    Update-View
    return $form
}

function Start-WindowProcess {
    $startInfo = New-Object Diagnostics.ProcessStartInfo
    $startInfo.FileName = [Diagnostics.Process]::GetCurrentProcess().MainModule.FileName
    $startInfo.Arguments = '-NoProfile -ExecutionPolicy Bypass -File "{0}" -ShowWindow' -f $PSCommandPath
    $startInfo.UseShellExecute = $false
    $startInfo.CreateNoWindow = $true
    $process = [Diagnostics.Process]::Start($startInfo)

    $deadline = (Get-Date).AddSeconds($script:LaunchTimeoutSeconds)
    while (-not $process.HasExited -and (Get-Date) -lt $deadline) {
        $process.Refresh()
        if ($process.MainWindowHandle -ne [IntPtr]::Zero) { return }
        Start-Sleep -Milliseconds 100
    }
    if ($process.HasExited -and $process.ExitCode -ne 0) {
        Write-Host 'Program açılamadı. / The program could not start.'
        exit 1
    }
}

function Show-WindowOnTop {
    $form = $script:Ui.Form
    if ($form.WindowState -eq [Windows.Forms.FormWindowState]::Minimized) {
        $form.WindowState = [Windows.Forms.FormWindowState]::Normal
    }
    $form.TopMost = $true
    $form.Activate()
    $form.TopMost = $false
}

function Start-App {
    $isFirstInstance = $false
    $showRequest = New-Object Threading.EventWaitHandle $false, 'AutoReset', $script:InstanceName, ([ref]$isFirstInstance)
    if (-not $isFirstInstance) {
        [void]$showRequest.Set()
        $showRequest.Dispose()
        return
    }

    $script:ShowRequest = $showRequest
    try {
        $window = New-MainWindow
        $script:Ui.Timer.Add_Tick({ if ($script:ShowRequest.WaitOne(0)) { Show-WindowOnTop } })
        $window.Add_Shown({
                Show-WindowOnTop
                $script:Ui.Timer.Start()
            })
        [void]$window.ShowDialog()
        $script:Ui.Timer.Dispose()
        $window.Dispose()
    }
    catch {
        Add-Type -AssemblyName System.Windows.Forms
        [void][Windows.Forms.MessageBox]::Show($_.Exception.Message, 'Tale of Immortal Fix')
        exit 1
    }
    finally { $showRequest.Dispose() }
}
if ($MyInvocation.InvocationName -ne '.') {
    if ($ShowWindow) { Start-App } else { Start-WindowProcess }
}
