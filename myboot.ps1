#Requires -RunAsAdministrator
# BootRepairMenu.ps1
# Script de reparo de boot com menu - Windows 7 / 10 / 11
# Autor: Assistente Grok
# Compatível com MBR (BIOS) e GPT (UEFI)

# ============================================================
# Configurações iniciais
# ============================================================
$Host.UI.RawUI.WindowTitle = "Boot Repair Menu - Windows 7/10/11"
$ErrorActionPreference = "Continue"
$LogFile = "\( env:TEMP\BootRepair_ \)(Get-Date -Format 'yyyyMMdd_HHmmss').log"

function Write-Log {
    param([string]$Message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    "$timestamp - $Message" | Out-File -FilePath $LogFile -Append -Encoding UTF8
    Write-Host $Message
}

function Show-Header {
    Clear-Host
    Write-Host "============================================================" -ForegroundColor Cyan
    Write-Host "          BOOT REPAIR MENU - Windows 7 / 10 / 11" -ForegroundColor Cyan
    Write-Host "============================================================" -ForegroundColor Cyan
    Write-Host " Log: $LogFile" -ForegroundColor DarkGray
    Write-Host ""
}

function Detect-Firmware {
    try {
        $firmware = (Get-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control" -Name "PEFirmwareType" -ErrorAction SilentlyContinue).PEFirmwareType
        if ($firmware -eq 2) { return "UEFI" }
        elseif ($firmware -eq 1) { return "BIOS" }
    } catch {}
    
    # Fallback via bcdedit
    $bcd = bcdedit /enum firmware 2>$null
    if ($bcd -match "path") { return "UEFI" }
    return "BIOS (ou não detectado)"
}

function Show-Menu {
    Show-Header
    $fw = Detect-Firmware
    Write-Host " Firmware detectado: $fw" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  1. Listar discos e volumes (Get-Disk + diskpart)"
    Write-Host "  2. Atribuir letra de unidade (via diskpart - MBR/GPT)"
    Write-Host "  3. Reparar BCD com bcdboot (mostrar e descrever flags)"
    Write-Host "  4. Dual Boot - Adicionar Windows ao BCD"
    Write-Host "  5. Ver informações detalhadas do BCD atual"
    Write-Host "  6. Abrir diskpart interativo"
    Write-Host "  7. Sair"
    Write-Host ""
    Write-Host "============================================================" -ForegroundColor Cyan
}

# ============================================================
# 1. Listar discos e volumes
# ============================================================
function List-DisksAndVolumes {
    Show-Header
    Write-Host "=== LISTAGEM DE DISCOS E VOLUMES ===" -ForegroundColor Green
    Write-Host ""

    Write-Host "--- Via PowerShell (Get-Disk / Get-Partition) ---" -ForegroundColor Yellow
    try {
        Get-Disk | Format-Table Number, FriendlyName, Size, PartitionStyle, OperationalStatus -AutoSize
        Write-Host ""
        Get-Partition | Format-Table DiskNumber, PartitionNumber, DriveLetter, Size, Type, GptType -AutoSize
    } catch {
        Write-Host "Get-Disk não disponível (comum no Windows 7). Usando apenas diskpart..." -ForegroundColor Yellow
    }

    Write-Host ""
    Write-Host "--- Via diskpart (mais compatível) ---" -ForegroundColor Yellow
    $script = @"
list disk
list volume
list partition
"@
    $script | diskpart

    Write-Host ""
    Pause
}

# ============================================================
# 2. Atribuir letra de unidade via diskpart
# ============================================================
function Assign-DriveLetter {
    Show-Header
    Write-Host "=== ATRIBUIR LETRA DE UNIDADE (diskpart) ===" -ForegroundColor Green
    Write-Host ""
    Write-Host "Esta função usa diskpart e funciona em MBR (BIOS) e GPT (UEFI)."
    Write-Host "Recomendado: atribuir letra à partição EFI (geralmente \~100-500 MB, FAT32)"
    Write-Host "ou à partição do Windows que precisa de reparo."
    Write-Host ""

    # Mostrar volumes atuais
    Write-Host "Volumes atuais:" -ForegroundColor Yellow
    "list volume" | diskpart
    Write-Host ""

    $diskNum = Read-Host "Número do disco (ex: 0)"
    $partNum = Read-Host "Número da partição (ex: 1)"
    $letter  = Read-Host "Letra desejada (ex: S) - sem os dois pontos"

    if (-not $diskNum -or -not $partNum -or -not $letter) {
        Write-Host "Dados incompletos. Abortando." -ForegroundColor Red
        Pause
        return
    }

    $letter = $letter.ToUpper().TrimEnd(':')

    Write-Host ""
    Write-Host "Comando que será executado:" -ForegroundColor Cyan
    Write-Host "select disk $diskNum"
    Write-Host "select partition $partNum"
    Write-Host "assign letter=$letter"
    Write-Host ""

    $confirm = Read-Host "Confirmar? (S/N)"
    if ($confirm -notin @('S','s','Y','y')) {
        Write-Host "Operação cancelada." -ForegroundColor Yellow
        Pause
        return
    }

    $dpScript = @"
select disk $diskNum
select partition $partNum
assign letter=$letter
"@
    $dpScript | diskpart

    Write-Log "Letra $letter atribuída ao disco $diskNum partição $partNum"
    Write-Host ""
    Write-Host "Concluído. Verifique com a opção 1." -ForegroundColor Green
    Pause
}

# ============================================================
# 3. Reparar com bcdboot (com descrição das flags)
# ============================================================
function Repair-BCDboot {
    Show-Header
    Write-Host "=== REPARO COM BCDBOOT ===" -ForegroundColor Green
    Write-Host ""

    Write-Host "DESCRIÇÃO DAS FLAGS PRINCIPAIS DO BCDBOOT:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  /s <letra>     - Especifica a partição do sistema (EFI ou System Reserved)"
    Write-Host "                   Exemplo: /s S:   (use a letra que você atribuiu à EFI)"
    Write-Host ""
    Write-Host "  /f <firmware>  - Tipo de firmware:"
    Write-Host "                   UEFI  → cria apenas arquivos UEFI (mais comum atualmente)"
    Write-Host "                   BIOS  → cria apenas arquivos legados (MBR)"
    Write-Host "                   ALL   → cria ambos (útil em dual-boot híbrido)"
    Write-Host ""
    Write-Host "  /l <idioma>    - Idioma do boot menu (ex: pt-BR, en-US)"
    Write-Host ""
    Write-Host "  /v             - Modo verbose (mostra mais detalhes)"
    Write-Host ""
    Write-Host "  /m             → Copia o gerenciador de boot de uma instalação existente"
    Write-Host ""
    Write-Host "  /addlast       → Adiciona a entrada no final do menu (em vez de no início)"
    Write-Host ""
    Write-Host "----------------------------------------------------------"
    Write-Host ""

    $windowsPath = Read-Host "Caminho da pasta Windows (ex: C:\Windows ou D:\Windows)"
    if (-not (Test-Path "$windowsPath\System32")) {
        Write-Host "Caminho inválido! A pasta System32 não foi encontrada." -ForegroundColor Red
        Pause
        return
    }

    Write-Host ""
    Write-Host "Opções de firmware:"
    Write-Host "  1. UEFI (recomendado na maioria dos casos modernos)"
    Write-Host "  2. BIOS (sistemas legados / MBR)"
    Write-Host "  3. ALL  (cria arquivos para UEFI e BIOS)"
    $fwChoice = Read-Host "Escolha (1/2/3)"

    switch ($fwChoice) {
        "1" { $firmware = "UEFI" }
        "2" { $firmware = "BIOS" }
        "3" { $firmware = "ALL" }
        default { $firmware = "UEFI" }
    }

    $sysLetter = Read-Host "Letra da partição do sistema (EFI ou System Reserved). Deixe em branco para usar o padrão"
    $lang = Read-Host "Idioma (ex: pt-BR). Deixe em branco para usar o padrão do sistema"

    # Montar comando
    $cmd = "bcdboot `"$windowsPath`""
    if ($sysLetter) {
        $sysLetter = $sysLetter.TrimEnd(':') + ":"
        $cmd += " /s $sysLetter"
    }
    $cmd += " /f $firmware"
    if ($lang) { $cmd += " /l $lang" }
    $cmd += " /v"   # sempre verbose para ver o que está acontecendo

    Write-Host ""
    Write-Host "Comando que será executado:" -ForegroundColor Cyan
    Write-Host $cmd -ForegroundColor White
    Write-Host ""
    Write-Host "Explicação rápida do comando acima:"
    Write-Host "  - Copia os arquivos de boot da instalação em $windowsPath"
    Write-Host "  - /f $firmware → tipo de firmware escolhido"
    if ($sysLetter) { Write-Host "  - /s $sysLetter → partição do sistema explícita" }
    Write-Host "  - /v → modo detalhado"
    Write-Host ""

    $confirm = Read-Host "Executar o reparo? (S/N)"
    if ($confirm -notin @('S','s','Y','y')) {
        Write-Host "Operação cancelada." -ForegroundColor Yellow
        Pause
        return
    }

    Write-Host ""
    Write-Host "Executando..." -ForegroundColor Yellow
    Invoke-Expression $cmd

    Write-Log "bcdboot executado: $cmd"
    Write-Host ""
    Write-Host "Reparo concluído. Reinicie o computador e teste." -ForegroundColor Green
    Pause
}

# ============================================================
# 4. Dual Boot - Adicionar outra instalação do Windows
# ============================================================
function Dual-Boot {
    Show-Header
    Write-Host "=== DUAL BOOT - ADICIONAR WINDOWS AO BCD ===" -ForegroundColor Green
    Write-Host ""
    Write-Host "Esta opção usa bcdboot para adicionar uma segunda (ou terceira)"
    Write-Host "instalação do Windows ao menu de boot existente."
    Write-Host ""
    Write-Host "Flags relevantes:"
    Write-Host "  /addlast   → coloca a nova entrada no final do menu"
    Write-Host "  /d         → define a descrição personalizada da entrada"
    Write-Host ""

    $windowsPath = Read-Host "Caminho da pasta Windows da instalação que deseja adicionar (ex: D:\Windows)"
    if (-not (Test-Path "$windowsPath\System32")) {
        Write-Host "Caminho inválido!" -ForegroundColor Red
        Pause
        return
    }

    $description = Read-Host "Descrição que aparecerá no menu (ex: Windows 10 - Disco Secundário)"
    if (-not $description) { $description = "Windows" }

    $sysLetter = Read-Host "Letra da partição EFI/System (deixe em branco se for a mesma do sistema atual)"

    $cmd = "bcdboot `"$windowsPath`" /d `"$description`" /addlast /v"
    if ($sysLetter) {
        $sysLetter = $sysLetter.TrimEnd(':') + ":"
        $cmd += " /s $sysLetter"
    }

    # Detectar firmware e adicionar /f se necessário
    $fw = Detect-Firmware
    if ($fw -eq "UEFI") { $cmd += " /f UEFI" }
    elseif ($fw -eq "BIOS") { $cmd += " /f BIOS" }

    Write-Host ""
    Write-Host "Comando:" -ForegroundColor Cyan
    Write-Host $cmd
    Write-Host ""

    $confirm = Read-Host "Executar? (S/N)"
    if ($confirm -notin @('S','s','Y','y')) {
        Write-Host "Cancelado." -ForegroundColor Yellow
        Pause
        return
    }

    Invoke-Expression $cmd
    Write-Log "Dual-boot adicionado: $cmd"
    Write-Host ""
    Write-Host "Entrada adicionada. Use bcdedit /enum para verificar." -ForegroundColor Green
    Pause
}

# ============================================================
# 5. Ver BCD atual
# ============================================================
function Show-BCD {
    Show-Header
    Write-Host "=== BCD ATUAL ===" -ForegroundColor Green
    Write-Host ""
    Write-Host "--- Firmware ---" -ForegroundColor Yellow
    bcdedit /enum firmware
    Write-Host ""
    Write-Host "--- Boot Manager e Loaders ---" -ForegroundColor Yellow
    bcdedit /enum all
    Write-Host ""
    Pause
}

# ============================================================
# 6. Diskpart interativo
# ============================================================
function Open-Diskpart {
    Show-Header
    Write-Host "Abrindo diskpart interativo..." -ForegroundColor Yellow
    Write-Host "Digite 'exit' para voltar ao menu." -ForegroundColor DarkGray
    Write-Host ""
    diskpart
}

# ============================================================
# Loop principal do menu
# ============================================================
do {
    Show-Menu
    $choice = Read-Host "Escolha uma opção"

    switch ($choice) {
        "1" { List-DisksAndVolumes }
        "2" { Assign-DriveLetter }
        "3" { Repair-BCDboot }
        "4" { Dual-Boot }
        "5" { Show-BCD }
        "6" { Open-Diskpart }
        "7" { 
            Write-Host "Saindo..." -ForegroundColor Cyan
            break 
        }
        default {
            Write-Host "Opção inválida!" -ForegroundColor Red
            Start-Sleep -Seconds 1
        }
    }
} while ($true)

Write-Host ""
Write-Host "Log salvo em: $LogFile" -ForegroundColor DarkGray
Write-Host "Pressione qualquer tecla para sair..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")