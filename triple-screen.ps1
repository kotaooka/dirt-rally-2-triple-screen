param([string]$Process = 'dirtrally2', [string]$Folder, [string]$Launch = 'steam://rungameid/690790', [int]$WaitSeconds = 600, [int]$SettleSeconds = 30, [int]$GoneSeconds = 5, [string]$Language = (Get-UICulture).Name)
$version = '0.1.0'
$texts = if ($Language -like 'ja*') {
  @{
    NoConfig = 'DiRT Rally 2.0 の設定ファイルがありません。ゲームを一度起動してから、もう一度試してください。'
    BadConfig = '設定ファイルの形が想定と違うため、何も変えずに止めました。'
    Configured = 'ゲームの設定を {0} のウィンドウ表示にしました。'
    Waiting = 'DiRT Rally 2.0 の起動を待っています。'
    Exited = 'DiRT Rally 2.0 が終了しました。'
    MoveFailed = 'ウィンドウを動かせませんでした。'
    Done = 'DiRT Rally 2.0 を全画面（{0}）に合わせました。'
    NotFound = 'ウィンドウを全画面に合わせられませんでした。'
  }
} else {
  @{
    NoConfig = 'The DiRT Rally 2.0 settings file was not found. Start the game once, then try again.'
    BadConfig = 'The settings file is not in the expected format. Nothing was changed.'
    Configured = 'The game is set to a {0} window.'
    Waiting = 'Waiting for DiRT Rally 2.0 to start.'
    Exited = 'DiRT Rally 2.0 has closed.'
    MoveFailed = 'The window could not be moved.'
    Done = 'DiRT Rally 2.0 now covers all screens ({0}).'
    NotFound = 'The window could not be fitted to all screens.'
  }
}
Add-Type @'
using System;
using System.Runtime.InteropServices;
public static class Win {
  [StructLayout(LayoutKind.Sequential)] public struct Rect { public int Left, Top, Right, Bottom; }
  [DllImport("user32.dll")] public static extern bool SetProcessDpiAwarenessContext(IntPtr value);
  [DllImport("user32.dll")] public static extern int GetSystemMetrics(int index);
  [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr window, out Rect rect);
  [DllImport("user32.dll")] public static extern bool IsIconic(IntPtr window);
  [DllImport("user32.dll", EntryPoint = "GetWindowLongPtrW")] public static extern IntPtr GetStyle(IntPtr window, int index);
  [DllImport("user32.dll", EntryPoint = "SetWindowLongPtrW")] public static extern IntPtr SetStyle(IntPtr window, int index, IntPtr value);
  [DllImport("user32.dll", SetLastError = true)] public static extern bool SetWindowPos(IntPtr window, IntPtr after, int x, int y, int w, int h, uint flags);
}
'@
[Console]::OutputEncoding = [Text.Encoding]::UTF8
"DiRT Rally 2.0 Triple Screen $version"
[void][Win]::SetProcessDpiAwarenessContext([IntPtr](-4))
$x, $y, $w, $h, $screens = 76, 77, 78, 79, 80 | ForEach-Object { [Win]::GetSystemMetrics($_) }

if (-not (Get-Process $Process -ErrorAction SilentlyContinue)) {
  if (-not $Folder) { $Folder = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'My Games\DiRT Rally 2.0\hardwaresettings' }
  $config = Join-Path $Folder 'hardware_settings_config.xml'
  if (-not (Test-Path -LiteralPath $config)) {
    $texts.NoConfig
    exit 1
  }
  $old = [IO.File]::ReadAllText($config)
  $layout = if ($screens -eq 3) { '3x1' } else { '' }
  $new = $old
  foreach ($change in @(
    @('resolution', 'width', $w), @('resolution', 'height', $h), @('resolution', 'fullscreen', 0), @('eyefinity', 'force', $layout)
  )) {
    $pattern = [regex]('(?<=<{0}\s[^>]*\b{1}=")[^"]*(?=")' -f $change[0], $change[1])
    if ($pattern.Matches($new).Count -ne 1) {
      $texts.BadConfig
      exit 1
    }
    $new = $pattern.Replace($new, [string]$change[2])
  }
  if ($new -ne $old) {
    $backup = "$config.before-triple-screen"
    if (-not (Test-Path -LiteralPath $backup)) { Copy-Item -LiteralPath $config -Destination $backup -ErrorAction Stop }
    [IO.File]::WriteAllText($config, $new, (New-Object Text.UTF8Encoding $false))
  }
  $texts.Configured -f "${w}x${h}"
  Start-Process $Launch
  $texts.Waiting
}

$styleIndex, $frame = -16, 0x00CF0000
$noZOrder, $noActivate, $frameChanged = 0x4, 0x10, 0x20
$deadline = (Get-Date).AddSeconds($WaitSeconds)
$settled = $null
$lastSeen = $null
while ((Get-Date) -lt $deadline) {
  $game = Get-Process $Process -ErrorAction SilentlyContinue
  if ($game) {
    $lastSeen = Get-Date
  } elseif ($lastSeen -and ((Get-Date) - $lastSeen).TotalSeconds -ge $GoneSeconds) {
    $texts.Exited
    exit
  }
  $window = ($game | Where-Object MainWindowHandle -ne 0 | Select-Object -First 1).MainWindowHandle
  $rect = New-Object Win+Rect
  if ($window -and -not [Win]::IsIconic($window) -and [Win]::GetWindowRect($window, [ref]$rect) -and $rect.Right - $rect.Left -ge 800) {
    $style = [Win]::GetStyle($window, $styleIndex).ToInt64()
    $framed = ($style -band $frame) -ne 0
    $placed = -not $framed -and $rect.Left -eq $x -and $rect.Top -eq $y -and $rect.Right - $rect.Left -eq $w -and $rect.Bottom - $rect.Top -eq $h
    if (-not $placed) {
      $settled = $null
      if ($framed) { [void][Win]::SetStyle($window, $styleIndex, [IntPtr]($style -band -bnot $frame)) }
      if (-not [Win]::SetWindowPos($window, [IntPtr]::Zero, $x, $y, $w, $h, $noZOrder -bor $noActivate -bor $frameChanged)) {
        $texts.MoveFailed
        exit 1
      }
    } elseif (-not $settled) {
      $settled = Get-Date
    } elseif (((Get-Date) - $settled).TotalSeconds -ge $SettleSeconds) {
      $texts.Done -f "${w}x${h}"
      exit
    }
  }
  Start-Sleep -Milliseconds 500
}
$texts.NotFound
exit 1
