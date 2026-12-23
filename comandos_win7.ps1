Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

$largura = 160
$altura = 42
try {
    $host.UI.RawUI.WindowSize = New-Object System.Management.Automation.Host.Size($largura, $altura)
    $host.UI.RawUI.BufferSize = New-Object System.Management.Automation.Host.Size($largura, 500)
} catch { }

$comandos = @{
    1  = @{ Titulo = "Conexoes de Rede";        Cmd = "ncpa.cpl";                    Args = "";                                      Obj = "Configurar interfaces de rede e IP" }
    2  = @{ Titulo = "Central de Rede";         Cmd = "control.exe";                 Args = "/name Microsoft.NetworkAndSharingCenter";Obj = "Gerenciar redes, compartilhamento e Wi-Fi" }
    3  = @{ Titulo = "Personalizacao";          Cmd = "control.exe";                 Args = "/name Microsoft.Personalization";       Obj = "Temas, plano de fundo, cores e sons do Aero" }
    4  = @{ Titulo = "Painel de Controle";      Cmd = "control.exe";                 Args = "";                                      Obj = "Painel de Controle completo do Windows 7" }
    5  = @{ Titulo = "Programas e Recursos";    Cmd = "appwiz.cpl";                  Args = "";                                      Obj = "Desinstalar ou alterar programas instalados" }
    6  = @{ Titulo = "Programas Padrao";        Cmd = "control.exe";                 Args = "/name Microsoft.DefaultPrograms";       Obj = "Definir programas padrao e associacoes" }
    7  = @{ Titulo = "Contas Avancadas";        Cmd = "netplwiz";                    Args = "";                                      Obj = "Gerenciar usuarios locais e logon automatico" }
    8  = @{ Titulo = "Contas de Usuario";       Cmd = "control.exe";                 Args = "/name Microsoft.UserAccounts";          Obj = "Alterar senha, imagem e tipo de conta" }
    9  = @{ Titulo = "Credenciais do Windows";  Cmd = "control.exe";                 Args = "/name Microsoft.CredentialManager";     Obj = "Gerenciar senhas salvas de rede e web" }
    10 = @{ Titulo = "Gerenciamento de Disco";  Cmd = "diskmgmt.msc";                Args = "";                                      Obj = "Criar, formatar e redimensionar particoes" }
    11 = @{ Titulo = "Informacoes do Sistema";  Cmd = "msinfo32";                    Args = "";                                      Obj = "Inventario detalhado de hardware e software" }
    12 = @{ Titulo = "Versao do Windows";       Cmd = "winver";                      Args = "";                                      Obj = "Exibir build e Service Pack do Windows 7" }
    13 = @{ Titulo = "Diagnostico DirectX";     Cmd = "dxdiag";                      Args = "";                                      Obj = "Testar recursos graficos, som e DirectX 11" }
    14 = @{ Titulo = "Gerenciador de Tarefas";  Cmd = "taskmgr";                     Args = "";                                      Obj = "Monitorar processos, desempenho e rede" }
    15 = @{ Titulo = "Dispositivos e Impress."; Cmd = "control.exe";                 Args = "/name Microsoft.DevicesAndPrinters";    Obj = "Gerenciar impressoras, mouses e perifericos" }
    16 = @{ Titulo = "Central de Acoes";        Cmd = "control.exe";                 Args = "/name Microsoft.ActionCenter";          Obj = "Alertas de seguranca, UAC e manutencao" }
    17 = @{ Titulo = "Facilidade de Acesso";    Cmd = "control.exe";                 Args = "/name Microsoft.EaseOfAccessCenter";    Obj = "Lupa, narrador e recursos de acessibilidade" }
    18 = @{ Titulo = "Sistema (Classico)";      Cmd = "control.exe";                 Args = "/name Microsoft.System";                Obj = "Ver edicao, RAM, processador e ativacao" }
    19 = @{ Titulo = "Opcoes de Pasta";         Cmd = "control.exe";                 Args = "folders";                               Obj = "Mostrar arquivos ocultos e extensoes" }
    20 = @{ Titulo = "Firewall Avancado";       Cmd = "wf.msc";                      Args = "";                                      Obj = "Criar regras de entrada e saida no Firewall" }
    21 = @{ Titulo = "Opcoes de Energia";       Cmd = "powercfg.cpl";                Args = "";                                      Obj = "Gerenciar planos de energia e suspensao" }
    22 = @{ Titulo = "Area de Trabalho Remota"; Cmd = "mstsc.exe";                   Args = "";                                      Obj = "Conectar remotamente a outro computador (RDP)" }
    23 = @{ Titulo = "Data e Hora";             Cmd = "timedate.cpl";                Args = "";                                      Obj = "Ajustar fuso horario e sincronizacao NTP" }
    24 = @{ Titulo = "Ferramenta de Captura";   Cmd = "snippingtool";                Args = "";                                      Obj = "Capturar recortes de tela no Windows 7" }
    25 = @{ Titulo = "Windows Explorer";        Cmd = "explorer.exe";                Args = "";                                      Obj = "Gerenciar pastas e arquivos (Atalho: Win + E)" }
    26 = @{ Titulo = "Instalador de APPs";      Cmd = "\\LB1PROF-PC\files\rmt\instalador.ps1"; Args = "";                            Obj = "Executar script remoto de instalacao"; Tipo = "Script" }
    27 = @{ Titulo = "Barra de Tarefas/Iniciar";Cmd = "rundll32.exe";                Args = "shell32.dll,Options_RunDLL 1";          Obj = "Propriedades da Barra de Tarefas e Menu Iniciar" }
    28 = @{ Titulo = "Resolucao de Tela";       Cmd = "desk.cpl";                    Args = "";                                      Obj = "Ajustar resolucao, orientacao e monitores" }
    29 = @{ Titulo = "Desligar Computador";     Cmd = "shutdown.exe";                Args = "/s /t 0";                               Obj = "Desliga o computador imediatamente"; Confirmar = $true }
    30 = @{ Titulo = "Reiniciar Computador";    Cmd = "shutdown.exe";                Args = "/r /t 0";                               Obj = "Reinicia o computador imediatamente"; Confirmar = $true }
    31 = @{ Titulo = "Teclado Virtual";         Cmd = "osk";                         Args = "";                                      Obj = "Abrir teclado na tela" }
    32 = @{ Titulo = "Paint";                   Cmd = "mspaint";                     Args = "";                                      Obj = "Editor simples de imagens" }
    33 = @{ Titulo = "Bloco de Notas";          Cmd = "notepad";                     Args = "";                                      Obj = "Editor de texto simples" }
    34 = @{ Titulo = "Calculadora";             Cmd = "calc";                        Args = "";                                      Obj = "Calculadora padrao, cientifica e programador" }
    35 = @{ Titulo = "Agendador de Tarefas";    Cmd = "taskschd.msc";                Args = "";                                      Obj = "Automatizar execucao de programas e scripts" }
    36 = @{ Titulo = "Icones Area Notificacao"; Cmd = "explorer.exe";                Args = "shell:::{05d7b0f4-2121-4eff-bf6b-ed3f69b894d9}"; Obj = "Configurar icones do relogio/bandeja" }
    37 = @{ Titulo = "Central de Mobilidade";   Cmd = "mblctr.exe";                  Args = "";                                      Obj = "Brilho, volume, bateria e projetor (Notebooks)" }
    38 = @{ Titulo = "Recursos do Windows";     Cmd = "OptionalFeatures.exe";        Args = "";                                      Obj = "Ativar/desativar Telnet, IIS, Jogos e .NET" }
    39 = @{ Titulo = "Propriedades do Sistema"; Cmd = "sysdm.cpl";                   Args = "";                                      Obj = "Nome do PC, dominio, desempenho e restauracao" }
    40 = @{ Titulo = "Variaveis de Ambiente";   Cmd = "SystemPropertiesAdvanced.exe";Args = "";                                      Obj = "Configurar Path, variaveis do sistema e usuario" }
    41 = @{ Titulo = "Gerenc. de Dispositivos"; Cmd = "devmgmt.msc";                 Args = "";                                      Obj = "Verificar drivers, conflitos e hardware" }
    42 = @{ Titulo = "Servicos do Windows";     Cmd = "services.msc";                Args = "";                                      Obj = "Gerenciar servicos em segundo plano" }
    43 = @{ Titulo = "Visualizador de Eventos"; Cmd = "eventvwr.msc";                Args = "";                                      Obj = "Analisar logs de sistema, seguranca e apps" }
    44 = @{ Titulo = "Gerenc. do Computador";   Cmd = "compmgmt.msc";                Args = "";                                      Obj = "Console unificado de administracao local" }
    45 = @{ Titulo = "Monitor de Recursos";     Cmd = "resmon";                      Args = "";                                      Obj = "Monitoramento detalhado de CPU, RAM e Rede" }
    46 = @{ Titulo = "Limpeza de Disco";        Cmd = "cleanmgr";                    Args = "";                                      Obj = "Liberar espaco removendo arquivos temporarios" }
    47 = @{ Titulo = "Config. de Inicializacao";Cmd = "msconfig";                    Args = "";                                      Obj = "Gerenciar boot, servicos e programas iniciais" }
    48 = @{ Titulo = "Editor de Registro";      Cmd = "regedit";                     Args = "";                                      Obj = "Editar chaves de configuracao do Windows" }
    49 = @{ Titulo = "Politicas de Grupo";      Cmd = "gpedit.msc";                  Args = "";                                      Obj = "Diretivas locais (Edicoes Pro/Ultimate/Ent)" }
    50 = @{ Titulo = "Firewall do Windows";     Cmd = "firewall.cpl";                Args = "";                                      Obj = "Ativar/desativar Firewall por perfil de rede" }
    51 = @{ Titulo = "Windows Update";          Cmd = "wuapp.exe";                   Args = "";                                      Obj = "Verificar e instalar atualizacoes do Windows 7" }
    52 = @{ Titulo = "Backup e Restauracao";    Cmd = "sdclt.exe";                   Args = "";                                      Obj = "Criar imagem do sistema e disco de reparo" }

 53  = @{ Titulo = "Monitor de Desempenho";   Cmd = "perfmon";             Args = ""; Obj = "Coletar metricas e relatorios de hardware" }
    54  = @{ Titulo = "Diagnostico de Memoria";  Cmd = "mdsched";             Args = ""; Obj = "Agendar teste de RAM na reinicializacao" }
    55  = @{ Titulo = "Usuarios e Grupos Loc";   Cmd = "lusrmgr.msc";         Args = ""; Obj = "Gerenciar contas e grupos (Pro/Ultimate)" }
    56  = @{ Titulo = "Gerenc. de Certificados"; Cmd = "certmgr.msc";         Args = ""; Obj = "Visualizar certificados digitais do usuario" }
    57  = @{ Titulo = "Pol. Seguranca Local";    Cmd = "secpol.msc";          Args = ""; Obj = "Configurar politicas de senha e auditoria" }
    58  = @{ Titulo = "Compartilhamentos";       Cmd = "fsmgmt.msc";          Args = ""; Obj = "Monitorar pastas compartilhadas e sessoes" }
    59  = @{ Titulo = "Gerenc. de Impressao";    Cmd = "printmanagement.msc"; Args = ""; Obj = "Administrar impressoras e filas (Pro/Ultimate)" }
    60  = @{ Titulo = "Mapa de Caracteres";      Cmd = "charmap";             Args = ""; Obj = "Copiar simbolos e caracteres especiais" }


### Bloco 2 de 3: Opções 61 a 120 (CMD, Redes e WMI)
#Cole imediatamente abaixo da linha 60 (sem pular linhas em branco extras se não quiser):

#```powershell
    61  = @{ Titulo = "Pasta de Fontes";         Cmd = "shell:fonts";                 Args = ""; Obj = "Visualizar e instalar fontes no sistema";        Tipo = "App" }
    62  = @{ Titulo = "Pasta Inicializar";       Cmd = "shell:startup";               Args = ""; Obj = "Programas que abrem junto com o usuario";        Tipo = "App" }
    63  = @{ Titulo = "Pasta AppData Roaming";   Cmd = "shell:appdata";               Args = ""; Obj = "Acessar pasta oculta de configuracoes de apps";  Tipo = "App" }
    64  = @{ Titulo = "Pasta Temp do Sistema";   Cmd = "shell:windows\temp";          Args = ""; Obj = "Acessar arquivos temporarios do Windows";        Tipo = "App" }
    65  = @{ Titulo = "Prompt de Comando (CMD)"; Cmd = "cmd.exe";                     Args = ""; Obj = "Abrir o terminal classico do Windows";           Tipo = "App" }
    66  = @{ Titulo = "Windows PowerShell";      Cmd = "powershell.exe";              Args = ""; Obj = "Abrir o shell de automacao do Windows 7";      Tipo = "App" }
    67  = @{ Titulo = "PowerShell ISE";          Cmd = "powershell_ise.exe";          Args = ""; Obj = "Abrir o editor grafico de scripts PowerShell";   Tipo = "App" }
    68  = @{ Titulo = "Opcoes de Internet";      Cmd = "inetcpl.cpl";                 Args = ""; Obj = "Configurar proxy, cache e zonas do IE";          Tipo = "App" }
    69  = @{ Titulo = "Som e Dispositivos";      Cmd = "mmsys.cpl";                   Args = ""; Obj = "Configurar reproducao, gravacao e microfone";    Tipo = "App" }
    70  = @{ Titulo = "Regiao e Idioma";         Cmd = "intl.cpl";                    Args = ""; Obj = "Configurar layout de teclado ABNT2 e formatos";  Tipo = "App" }
    71  = @{ Titulo = "Ver IP Completo";         Cmd = "ipconfig /all";               Args = ""; Obj = "Exibir IP, Mascara, Gateway, DNS e MAC";       Tipo = "Console" }
    72  = @{ Titulo = "Limpar Cache DNS";        Cmd = "ipconfig /flushdns";          Args = ""; Obj = "Limpar cache de resolucao de nomes DNS";       Tipo = "Console" }
    73  = @{ Titulo = "Testar Conexao (Ping)";   Cmd = "ping 8.8.8.8";                Args = ""; Obj = "Testar conectividade com DNS do Google";       Tipo = "Console" }
    74  = @{ Titulo = "Rastrear Rota (Tracert)"; Cmd = "tracert -d 8.8.8.8";          Args = ""; Obj = "Mostrar saltos de roteadores ate o destino";    Tipo = "Console" }
    75  = @{ Titulo = "Portas e Conexoes Ativas";Cmd = "netstat -ano";                Args = ""; Obj = "Listar portas abertas e PIDs dos processos";   Tipo = "Console" }
    76  = @{ Titulo = "Tabela de Rotas";         Cmd = "route print";                 Args = ""; Obj = "Exibir tabela de roteamento IPv4 e IPv6";        Tipo = "Console" }
    77  = @{ Titulo = "Tabela ARP (IP x MAC)";   Cmd = "arp -a";                      Args = ""; Obj = "Visualizar dispositivos na rede local";          Tipo = "Console" }
    78  = @{ Titulo = "Consulta DNS (Nslookup)"; Cmd = "nslookup google.com";         Args = ""; Obj = "Testar resolucao de dominio no servidor DNS";  Tipo = "Console" }
    79  = @{ Titulo = "Listar Apps (WMIC)";      Cmd = "wmic product get name,version";Args = ""; Obj = "Listar softwares instalados via MSI (lento)";    Tipo = "Console" }
    80  = @{ Titulo = "Usuarios via CMD (Net)";  Cmd = "net user";                    Args = ""; Obj = "Listar contas de usuario locais pelo CMD";     Tipo = "Console" }
    81  = @{ Titulo = "Info Sistema no Terminal";Cmd = "systeminfo";                  Args = ""; Obj = "Exibir uptime, hotfixes e specs no console";   Tipo = "Console" }
    82  = @{ Titulo = "Drivers Instalados";      Cmd = "driverquery";                 Args = ""; Obj = "Listar todos os drivers carregados no sistema";Tipo = "Console" }
    83  = @{ Titulo = "Relatorio de Energia";    Cmd = "powercfg -energy";            Args = ""; Obj = "Analisar eficiencia energetica (Requer Admin)";Tipo = "Console" }
    84  = @{ Titulo = "Verificar Arquivos (SFC)";Cmd = "sfc /scannow";                Args = ""; Obj = "Reparar arquivos corrompidos (Requer Admin)";  Tipo = "Console" }
    85  = @{ Titulo = "Gerenciador Diskpart";    Cmd = "diskpart";                    Args = ""; Obj = "Particionamento avancado em linha de comando";   Tipo = "App" }
    86  = @{ Titulo = "Politica de Execucao";    Cmd = "Get-ExecutionPolicy -List";   Args = ""; Obj = "Ver permissoes de execucao de scripts PS";     Tipo = "PS" }
    87  = @{ Titulo = "Versao do PowerShell";    Cmd = '$PSVersionTable | Format-Table -AutoSize'; Args = ""; Obj = "Exibir versao do PowerShell (v2.0 padrao Win7)"; Tipo = "PS" }
    88  = @{ Titulo = "Info Sistema (WMI)";      Cmd = "Get-WmiObject Win32_OperatingSystem | Format-List Caption,Version,OSArchitecture,CSName"; Args = ""; Obj = "Resumo do Windows 7 via WMI"; Tipo = "PS" }
    89  = @{ Titulo = "Tempo Ligado (Uptime)";   Cmd = '$os = Get-WmiObject Win32_OperatingSystem; (Get-Date) - $os.ConvertToDateTime($os.LastBootUpTime)'; Args = ""; Obj = "Calcular tempo ligado no Win7"; Tipo = "PS" }
    90  = @{ Titulo = "Top 10 Processos (CPU)";  Cmd = "Get-Process | Sort-Object CPU -Descending | Select-Object -First 10 Name,Id,CPU"; Args = ""; Obj = "Listar os 10 processos que mais usam CPU"; Tipo = "PS" }
    91  = @{ Titulo = "Top 10 Processos (RAM)";  Cmd = "Get-Process | Sort-Object WS -Descending | Select-Object -First 10 Name,Id,WS";   Args = ""; Obj = "Listar os 10 processos que mais consomem RAM"; Tipo = "PS" }
    92  = @{ Titulo = "Servicos em Execucao";    Cmd = "Get-Service | Where-Object { `$_.Status -eq 'Running' } | Select-Object -First 25"; Args = ""; Obj = "Listar servicos ativos (sintaxe PS 2.0)"; Tipo = "PS" }
    93  = @{ Titulo = "Servicos Parados";        Cmd = "Get-Service | Where-Object { `$_.Status -eq 'Stopped' } | Select-Object -First 25"; Args = ""; Obj = "Listar servicos parados (sintaxe PS 2.0)"; Tipo = "PS" }
    94  = @{ Titulo = "Discos Fisicos (WMI)";    Cmd = "Get-WmiObject Win32_DiskDrive | Format-Table Index,Model,InterfaceType,Size,Partitions"; Args = ""; Obj = "Ver discos fisicos conectados via WMI"; Tipo = "PS" }
    95  = @{ Titulo = "Volumes e Espaco (WMI)";  Cmd = "Get-WmiObject Win32_LogicalDisk -Filter 'DriveType=3' | Format-Table DeviceID,VolumeName,FileSystem,FreeSpace,Size"; Args = ""; Obj = "Verificar unidades locais e espaco livre"; Tipo = "PS" }
    96  = @{ Titulo = "Particoes (WMI)";         Cmd = "Get-WmiObject Win32_DiskPartition | Format-Table Name,Type,Size,Bootable"; Args = ""; Obj = "Listar particoes e status de boot"; Tipo = "PS" }
    97  = @{ Titulo = "Adaptadores Rede (WMI)";  Cmd = "Get-WmiObject Win32_NetworkAdapter -Filter 'NetEnabled=True' | Format-Table Name,MACAddress,Speed"; Args = ""; Obj = "Ver placas de rede ativas e MAC"; Tipo = "PS" }
    98  = @{ Titulo = "Configuracao IP (WMI)";   Cmd = "Get-WmiObject Win32_NetworkAdapterConfiguration -Filter 'IPEnabled=True' | Format-Table Description,IPAddress,DefaultIPGateway"; Args = ""; Obj = "Listar IPs e Gateways ativos"; Tipo = "PS" }
    99  = @{ Titulo = "Testar Ping (PS 2.0)";    Cmd = "Test-Connection -ComputerName 8.8.8.8 -Count 4"; Args = ""; Obj = "Testar conectividade usando cmdlet nativo Win7"; Tipo = "PS" }
    100 = @{ Titulo = "Testar Gateway Local";    Cmd = "Test-Connection -ComputerName localhost -Count 2"; Args = ""; Obj = "Testar pilha TCP/IP local via PowerShell"; Tipo = "PS" }
    101 = @{ Titulo = "Conexoes TCP (Netstat)";  Cmd = "netstat -ano | findstr ESTABLISHED"; Args = ""; Obj = "Filtrar apenas conexoes TCP estabelecidas"; Tipo = "Console" }
    102 = @{ Titulo = "Cache DNS (DisplayDNS)";  Cmd = "ipconfig /displaydns | more";        Args = ""; Obj = "Exibir registros salvos no cache DNS"; Tipo = "Console" }
    103 = @{ Titulo = "Usuarios Locais (WMI)";   Cmd = "Get-WmiObject Win32_UserAccount -Filter 'LocalAccount=True' | Format-Table Name,Disabled,Lockout"; Args = ""; Obj = "Listar contas locais via WMI"; Tipo = "PS" }
    104 = @{ Titulo = "Grupos Locais (WMI)";     Cmd = "Get-WmiObject Win32_Group -Filter 'LocalAccount=True' | Format-Table Name,Description"; Args = ""; Obj = "Listar grupos locais via WMI"; Tipo = "PS" }
    105 = @{ Titulo = "Membros Administradores"; Cmd = "net localgroup Administradores";       Args = ""; Obj = "Ver quais contas pertencem aos Administradores"; Tipo = "Console" }
    106 = @{ Titulo = "Pastas Compartilhadas";   Cmd = "Get-WmiObject Win32_Share | Format-Table Name,Path,Description"; Args = ""; Obj = "Listar compartilhamentos ativos via WMI"; Tipo = "PS" }
    107 = @{ Titulo = "Atualizacoes Instaladas"; Cmd = "Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 15"; Args = ""; Obj = "Listar ultimos pacotes KB instalados"; Tipo = "PS" }
    108 = @{ Titulo = "Ultimos Erros do Sistema";Cmd = "Get-EventLog -LogName System -EntryType Error -Newest 10"; Args = ""; Obj = "Ler os 10 erros mais recentes do log System"; Tipo = "PS" }
    109 = @{ Titulo = "Info Processador (CPU)";  Cmd = "Get-WmiObject Win32_Processor | Format-List Name,NumberOfCores,NumberOfLogicalProcessors,MaxClockSpeed"; Args = ""; Obj = "Ver nucleos, threads e clock da CPU"; Tipo = "PS" }
    110 = @{ Titulo = "Info Memoria RAM";        Cmd = "Get-WmiObject Win32_PhysicalMemory | Format-Table BankLabel,Capacity,Speed,Manufacturer"; Args = ""; Obj = "Ver pentes de RAM e frequencia"; Tipo = "PS" }
    111 = @{ Titulo = "Placa-Mae e BIOS";        Cmd = "Get-WmiObject Win32_BIOS | Format-List Manufacturer,SMBIOSBIOSVersion,ReleaseDate"; Args = ""; Obj = "Consultar fabricante e versao da BIOS"; Tipo = "PS" }
    112 = @{ Titulo = "Status Firewall (Netsh)"; Cmd = "netsh advfirewall show allprofiles state"; Args = ""; Obj = "Ver status dos perfis de Firewall no Win7"; Tipo = "Console" }
        113 = @{ Titulo = "Config. Proxy (Netsh)";   Cmd = "netsh winhttp show proxy";             Args = ""; Obj = "Verificar configuracao de proxy do sistema"; Tipo = "Console" }
    114 = @{ Titulo = "Variaveis de Ambiente";   Cmd = "Get-ChildItem Env: | Format-Table Name,Value"; Args = ""; Obj = "Listar todas as variaveis de ambiente ativas"; Tipo = "PS" }
    115 = @{ Titulo = "Apps na Inicializacao";   Cmd = "Get-WmiObject Win32_StartupCommand | Format-Table Name,Command,Location"; Args = ""; Obj = "Auditar programas configurados no boot"; Tipo = "PS" }
    116 = @{ Titulo = "Impressoras Instaladas";  Cmd = "Get-WmiObject Win32_Printer | Format-Table Name,DriverName,PortName"; Args = ""; Obj = "Listar impressoras e portas via WMI"; Tipo = "PS" }
    117 = @{ Titulo = "Tarefas Agendadas (CMD)"; Cmd = "schtasks /query /fo TABLE | more";   Args = ""; Obj = "Listar tarefas agendadas no Windows 7"; Tipo = "Console" }
    118 = @{ Titulo = "Verificar Disco (CHKDSK)";Cmd = "chkdsk C:";                            Args = ""; Obj = "Verificar integridade do sistema de arquivos NTFS"; Tipo = "Console" }
    119 = @{ Titulo = "Reparar Sistema (DISM)";  Cmd = "dism /online /get-packages | more";    Args = ""; Obj = "Listar pacotes e atualizacoes integradas"; Tipo = "Console" }
    120 = @{ Titulo = "Ajuda Comandos PS 2.0";   Cmd = "Get-Command -CommandType Cmdlet | Select-Object -First 25 Name,PSSnapIn"; Args = ""; Obj = "Explorar cmdlets nativos do PowerShell"; Tipo = "PS" }

}


    ### Bloco 3 de 3: Funções e Loop de Execução (Compatível com PowerShell 2.0)
#Cole imediatamente abaixo do Bloco 2 para fechar o arquivo:

#```powershell
function Mostrar-Menu {
    Clear-Host
    Write-Host "--- PAINEL DE COMANDOS DO WINDOWS 7 (AULAS DE TI) --------------------------------------------------------------------" -ForegroundColor Cyan
    for ($i = 1; $i -le 30; $i++) {
        $cols = foreach ($offset in 0, 30, 60, 90) {
            $idx = $i + $offset
            $nome = if ($comandos.ContainsKey($idx)) { $comandos[$idx].Titulo } else { "---" }
            "{0}.{1}" -f $idx, $nome
        }
        "{0,-35} {1,-35} {2,-35} {3,-35}" -f $cols[0], $cols[1], $cols[2], $cols[3]
    }
    Write-Host "----------------------------------------------------------------------------------------------------------------------" -ForegroundColor Cyan
    Write-Host " Escolha (1-120) ou '0' para Sair: " -NoNewline
}

function Executar-Item($item) {
    Clear-Host
    Write-Host "=== EXECUTANDO: $($item.Titulo) ===" -ForegroundColor Yellow
    Write-Host "Comando: $($item.Cmd) $($item.Args)" -ForegroundColor DarkYellow
    Write-Host "Objetivo: $($item.Obj)`n" -ForegroundColor Green
    if ($item.Confirmar) {
        $resp = Read-Host "Tem certeza que deseja executar esta acao? (S/N)"
        if ($resp -notmatch "^[sS]$") { return }
    }
    try {
        if ($item.Tipo -eq "Script") { & $item.Cmd }
        elseif ($item.Tipo -eq "Console") { cmd.exe /c "$($item.Cmd) $($item.Args)" }
        elseif ($item.Tipo -eq "PS") { Invoke-Expression $item.Cmd | Out-Host }
        elseif ([string]::IsNullOrEmpty($item.Args)) { Start-Process -FilePath $item.Cmd -ErrorAction Stop }
        else { Start-Process -FilePath $item.Cmd -ArgumentList $item.Args -ErrorAction Stop }
    } catch {
        Write-Host "[ERRO] Nao foi possivel executar '$($item.Cmd)'." -ForegroundColor Red
    }
    Write-Host "`nPressione qualquer tecla para voltar..."
    $null = [System.Console]::ReadKey($true)
}

do {
    Mostrar-Menu
    $selecao = Read-Host
    if ($selecao -eq "0") { break }
    $num = 0
    if ([int]::TryParse($selecao, [ref]$num)) {
        if ($comandos.ContainsKey($num)) {
            Executar-Item -item $comandos[$num]
        }
    }
} while ($true)