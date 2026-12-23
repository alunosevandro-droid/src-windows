# Ajuste de buffer e janela
# Liberar só na janela atual (sem alterar o sistema):
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

$largura = 160
$altura = 40
# Prevenção de erro caso o console não suporte redimensionamento direto
try {
    $host.UI.RawUI.WindowSize = New-Object System.Management.Automation.Host.Size($largura, $altura)
    $host.UI.RawUI.BufferSize = New-Object System.Management.Automation.Host.Size($largura, 500)
} catch { }

function Mostrar-Menu {
    param ([HashTable]$Itens)
    Clear-Host
    Write-Host "--- PAINEL DE COMANDOS DO WINDOWS (120 OPCOES) ----------------------------------------------------------------------" -ForegroundColor Cyan
    
    for ($i = 1; $i -le 30; $i++) {
        # Cálculo correto das colunas (saltos de 30)
        $idx1 = $i
        $idx2 = $i + 30
        $idx3 = $i + 60
        $idx4 = $i + 90

        $c1 = "{0}.{1}" -f $idx1, $Itens[$idx1]
        $c2 = "{0}.{1}" -f $idx2, $Itens[$idx2]
        $c3 = "{0}.{1}" -f $idx3, $Itens[$idx3]
        $c4 = "{0}.{1}" -f $idx4, $Itens[$idx4]

        # Formatação alinhada (ajustei o espaçamento para 35 para caber na tela)
        "{0,-35} {1,-35} {2,-35} {3,-35}" -f $c1, $c2, $c3, $c4
    }
    Write-Host "----------------------------------------------------------------------------------------------------------------------" -ForegroundColor Cyan
    Write-Host " Escolha (1-120) ou '0' para Sair: " -NoNewline
}

# Inicializa o dicionário com nomes genéricos
$opcoes = @{}
for ($n = 1; $n -le 120; $n++) { $opcoes[$n] = "Cmd $n" }

# Customização das opções (Exemplos)
$opcoes[1] = "Conexoes de Rede"
$opcoes[2] = "Configuracoes de redes" # Texto que aparecerá na coluna 1
$opcoes[3] = "Personalizar" # Texto que aparecerá na coluna 1
$opcoes[4] = "Config. gerais" # Texto que aparecerá na coluna 1
$opcoes[5] = "Aplicativos" # Texto que aparecerá na coluna 1
$opcoes[6] = "APPs Padrao" # Texto que aparecerá na coluna 1
$opcoes[7] = "Conta de usuario" # Texto que aparecerá na coluna 1
$opcoes[8] = "Conta Usuario atual" # Texto que aparecerá na coluna 1
$opcoes[9] = "Add remover conta" # Texto que aparecerá na coluna 1
$opcoes[10] = "Gerenciamento de discos" # Texto que aparecerá na coluna 1
$opcoes[11] = "Informacoes do sistema" # Texto que aparecerá na coluna 1
$opcoes[12] = "Versao de Compilacao" # Texto que aparecerá na coluna 1
$opcoes[13] = "Info DirectX" # Texto que aparecerá na coluna 1
$opcoes[14] = "Gerenciador de tarefas" # Texto que aparecerá na coluna 1
$opcoes[15] = "Configurar dispositivos" # Texto que aparecerá na coluna 1
$opcoes[16] = "Privacidade e seguranca" # Texto que aparecerá na coluna 1
$opcoes[17] = "Acessibilidade" # Texto que aparecerá na coluna 1
$opcoes[18] = "Config. Sistema" # Texto que aparecerá na coluna 1
$opcoes[19] = "Painel de controle" # Texto que aparecerá na coluna 1
$opcoes[20] = "Config. avancadas de FIREWALL" # Texto que aparecerá na coluna 1
$opcoes[21] = "Plano de energia" # Texto que aparecerá na coluna 1
$opcoes[22] = "Abrir acesso remoto" # Texto que aparecerá na coluna 1
$opcoes[23] = "Config. Data e hora" # Texto que aparecerá na coluna 1
$opcoes[24] = "Captura de tela" # Texto que aparecerá na coluna 1
$opcoes[25] = "Abrir windows explorer" # Texto que aparecerá na coluna 1
$opcoes[26] = "Instalador de APPs" # Texto que aparecerá na coluna 1
$opcoes[27] = "Config. Barra de tarefas" # Texto que aparecerá na coluna 1
$opcoes[28] = "Config. de Tela" # Texto que aparecerá na coluna 1
$opcoes[29] = "Desligar o Computador'" # Texto que aparecerá na coluna 1
$opcoes[30] = "Reiniciar o Computador" # Texto que aparecerá na coluna 1
$opcoes[31] = "Abrir app 'teclado virtual'" # Texto que aparecerá na coluna 2
$opcoes[32] = "Abrir app 'Paint'" # Texto que aparecerá na coluna 2
$opcoes[33] = "Abrir app 'Bloco de notas''" # Texto que aparecerá na coluna 2
$opcoes[34] = "Abrir app 'Calculadora''" # Texto que aparecerá na coluna 2
$opcoes[35] = "Abrir app 'Windows Explorer''" # Texto que aparecerá na coluna 2
$opcoes[36] = "Abrir 'Ger. de tarefas'" # Texto que aparecerá na coluna 2
$opcoes[37] = "Abrir 'Notificacoes'" # Texto que aparecerá na coluna 2
$opcoes[38] = "Abrir 'P. de energia' classico" # Texto que aparecerá na coluna 2
$opcoes[39] = "Abrir 'P. de energia' moderno" # Texto que aparecerá na coluna 2
$opcoes[40] = "Abrir 'Prog. e recursos' " # Texto que aparecerá na coluna 2
$opcoes[41] = "Abrir 'Prog. padrao'" # Texto que aparecerá na coluna 2
$opcoes[42] = "Abrir 'Propr. do sistema'" # Texto que aparecerá na coluna 2
$opcoes[61] = "Abrir Fontes" # Texto que aparecerá na coluna 1

do {
    Mostrar-Menu -Itens $opcoes
    $selecao = Read-Host
    
    if ($selecao -eq "0") { break }

    if ([int]::TryParse($selecao, [ref]0)) {
        $selInt = [int]$selecao
        if ($selInt -ge 1 -and $selInt -le 120) {
            Clear-Host
            Write-Host ">>> EXECUTANDO: $($opcoes[$selInt])" -ForegroundColor Yellow
            
            switch ($selInt) {
                   1 { 
        Write-Host "Abrindo Conexoes de Rede..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ncpa.cpl " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Configurar as interfaces de rede " -ForegroundColor Green
        Start-Process ncpa.cpl 
    }
                2 { 
        Write-Host "Abrindo Configuracoes de redes..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings:network-status " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Configurar as conexoes de rede no Windows " -ForegroundColor Green
        Write-Host "======== Conectar, gerenciar redes conhecidas e rede limitada" -ForegroundColor Yellow
        Write-Host "======== Ethernet: Autenticacao, configuracoes de IP e DSN, rede Linmitada" -ForegroundColor Yellow
        Write-Host "======== VPN: Adicionar, conectar, gerenciar" -ForegroundColor Yellow
        Write-Host "======== Hotspot movel: Compartilhar sua conexao com internet" -ForegroundColor Yellow
        Write-Host "======== Modo aviao: Parar comunicacao sem fio" -ForegroundColor Yellow
        Write-Host "======== Proxy: Servidor proxy para conexoes Wi-fi e Ethernet" -ForegroundColor Yellow
        Write-Host "======== Conexao discada: Configurar uma conexao discada com a internet" -ForegroundColor Yellow
        Write-Host "======== Configuracao avancada de rede: Exibir todos os adaptadores de rede, redefinir a rede" -ForegroundColor Yellow
        Start-Process "ms-settings:network-status"
    }

                3 { 
        Write-Host "Abrindo Configuracoes de Personalizacao do Windows..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings:personalization " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Acessar as configuracoes de personalizacao do Windows " -ForegroundColor Green
        Write-Host "::::::::::Cores | Temas | Iluminacao dinamica | Tela de bloqueio | Entrada de texto " -ForegroundColor Green
        Write-Host "::::::::::Iniciar | Barra de tarefas | Fontes " -ForegroundColor Green
        Start-Process "ms-settings:personalization"
    }
                4 { 
        Write-Host "Abrindo Configurações Gerais do Windows..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings: " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Acessar as configuracoes gerais do Windows " -ForegroundColor Green
        Start-Process "ms-settings:"
    }
                5 { 
        Write-Host "Abrindo Aplicativos..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings:appsfeatures " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Acessar aplicativos instalados no Windows " -ForegroundColor Green
        Start-Process "ms-settings:appsfeatures"
    }
                6 { 
        Write-Host "Abrindo Aplicativos padrao..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings:appsfeatures " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Configurar aplicativos padrao do sistema no Windows " -ForegroundColor Green
        Start-Process "ms-settings:defaultapps"
    }
                7 { 
        Write-Host "Abrindo contas de usuarios avancado..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: netplwiz " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Configurar contas avancadas do usuario no Windows " -ForegroundColor Green
        Start-Process "netplwiz"
    }
                8 { 
        Write-Host "Abrindo conta de usuario atual..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings:yourinfo " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Configuracao da conta atual do usuario no Windows " -ForegroundColor Green
        Start-Process "ms-settings:yourinfo"
    }
                9 { 
        Write-Host "Abrindo Adicionar ou remover contas de usuario..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings:otherusers " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Adicionar ou remover contas de usuarios no Windows " -ForegroundColor Green
        Start-Process "ms-settings:otherusers"
    }
    
                10 { 
        Write-Host "Abrindo gerenciamento de disco..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: diskmgmt.msc " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Configuracao de discos " -ForegroundColor Green
        Start-Process "diskmgmt.msc"
    }
                11 { 
        Write-Host "Abrindo Informacoes do sistema..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: msinfo32 " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Informacoes do sistema " -ForegroundColor Green
        Start-Process "msinfo32"
    }
                12 { 
        Write-Host "Abrindo janela de versao do windows 11..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: winver " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Visualizar versao de compilacao do windows " -ForegroundColor Green
        Start-Process "winver"
    }
                13 { 
        Write-Host "Abrindo janela info Directx..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: dxdiag " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Visualizar Infos do DirectX " -ForegroundColor Green
        Start-Process "dxdiag"
    }
                14 { 
        Write-Host "Abrindo gerenciador de tarefa..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: taskmgr " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Visualizar 'gerenciador de tarefas' " -ForegroundColor Green
        Start-Process "taskmgr"
    }
                15 { 
        Write-Host "Abrindo configuracao de dispostivos..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings:connecteddevices " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Configurar dispositivos " -ForegroundColor Green
        Start-Process "ms-settings:connecteddevices"
    }
                16 { 
        Write-Host "Abrindo privacidade e seguranca..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings:privacy " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Configurar Privacidade e seguranca do windows " -ForegroundColor Green
        Start-Process "ms-settings:privacy"
    }
                17 { 
        Write-Host "Abrindo Acessiblidade..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings:easeofaccess " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Configurar acessibilidade do windows " -ForegroundColor Green
        Start-Process "ms-settings:easeofaccess"
    }
                18 { 
        Write-Host "Abrindo Config. Sistema..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings:system " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Configurar sistema do windows " -ForegroundColor Green
        Write-Host "::::::::::Tela | Som | Notificacoes | Foco | Energia | Armazenamento " -ForegroundColor Green
        Write-Host "::::::::::Compartilhamento | Multitarefas | Avancado | Solucao de problemas" -ForegroundColor Green
        Write-Host "::::::::::Recuperacao | Projetor | Area de trabalho remoto | Area de transferencia" -ForegroundColor Green
        Write-Host "::::::::::Componentes do sistema | Componentes de IA | Recursos opcionais | Sobre" -ForegroundColor Green
        Start-Process "ms-settings:system"
    }

                19 { 
        Write-Host "Abrindo Painel de controle classico..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: control " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir painel de controle classico " -ForegroundColor Green
        Start-Process "control"
    }
    


                20 { 
        Write-Host "Abrir configuracoes avancadas de firewall..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: wf.msc " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir configuracoes avancadas do firewall " -ForegroundColor Green
        Start-Process "wf.msc"
    }
                21 { 
        Write-Host "Abrir 'Plano de energia'..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: powercfg.cpl " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir app 'Plano de energia' " -ForegroundColor Green
        Start-Process "powercfg.cpl"
    }
                22 { 
        Write-Host "Abrir 'area de acesso remoto'..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: mstsc.exe " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir a Area de Acesso Remoto " -ForegroundColor Green
        Start-Process "mstsc.exe"
    }

                23 { 
        Write-Host "Config 'Data e hora'..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: timedate.cpl " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Configurar data e hora do sistema " -ForegroundColor Green
        Start-Process "timedate.cpl"
    }
                24 { 
        Write-Host "Captura de tela..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: snippingtool " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Capturar tela do monitor (print)' " -ForegroundColor Green
        Write-Host "======== Pode usar tambem a tecla de atalho: windows + shift + S" -ForegroundColor Green
        Write-Host "======== Ou a tecla 'printscreen' do teclado" -ForegroundColor Green
        Start-Process "snippingtool"
    }
                25 { 
         Write-Host "Windows explorer (explorador de arquivo)..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: explorer " -ForegroundColor Green
        Write-Host "Objetivo: Abrir programa de explorador de arquivo 'explorer' " -ForegroundColor DarkYellow
        Write-Host "======== Pode usar tambem a tecla de atalho: windows + E" -ForegroundColor Green
        Start-Process "explorer"
    }
                26 { 
        Write-Host "Instalador de APPs..." -ForegroundColor Green
        Write-Host "Instalação de app de terceiros... " -ForegroundColor DarkYellow
        Write-Host "Iniciando Script..." -ForegroundColor Yellow
            & "\\LB1PROF-PC\files\rmt\instalador.ps1"
    }
                27 { 
        Write-Host "Abrir config. 'Barra de tarefas'..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings:taskbar " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir configuracao da 'Barra de tarefas' " -ForegroundColor Green
        Start-Process "ms-settings:taskbar"
    }
                28 { 
        Write-Host "Abrir config. de Tela..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings:display " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir 'configuracao de tela' " -ForegroundColor Green
        Start-Process "ms-settings:display"
    }
                29 { 
        Write-Host "Desligar o 'Computador'..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: shutdown /s /t 0 " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Desliga o computador imediatamente " -ForegroundColor Green
        Write-Host "Pressione qualquer tecla para continuar ou ctrl+z para cancelar..."
        [void][System.Console]::ReadKey($FALSE)
        Start-Process "shutdown /s /t 0"
    }
                30 { 
        Write-Host "Reiniciar o Computador..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: shutdown /r /t 0 " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Reiniciar o Computador imediatamente " -ForegroundColor Green
        Write-Host "Pressione qualquer tecla para continuar ou ctrl+z para cancelar..."
        [void][System.Console]::ReadKey($FALSE)
        Start-Process "shutdown /r /t 0"
    }
                31 { 
        Write-Host "Abrir teclado virtual..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: osk " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir 'teclado virtual' " -ForegroundColor Green
        Start-Process "osk"
    }

                32 { 
        Write-Host "Abrir app 'MsPaint'..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: mspaint " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir app 'bloco de notas' " -ForegroundColor Green
        Start-Process "mspaint"
    }

                33 { 
        Write-Host "Abrir app 'Bloco de notas'..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: notepad " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir app 'bloco de notas' " -ForegroundColor Green
        Start-Process "notepad"
    }
                34 { 
        Write-Host "Abrir app 'Calculadora'..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: calc " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir app 'Calculadora' " -ForegroundColor Green
        Start-Process "calc"
    }
                35 { 
         Write-Host "Windows explorer (explorador de arquivo)..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: explorer " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir programa de explorador de arquivo 'explorer' " -ForegroundColor Green
        Write-Host "======== Pode usar tambem a tecla de atalho: windows + E" -ForegroundColor Green
        Start-Process "explorer"
    }

                36 { 
         Write-Host "Abrir app 'Agendador de tarefas'..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: taskschd.msc " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir o 'Agendador de Tarefas do Windows' " -ForegroundColor Green
        Write-Host "Aprenda a gerenciar tarefas repetitivas" -ForegroundColor Green
        Start-Process "taskschd.msc"
    }

                37 { 
         Write-Host "Abrir configuracoes de 'Notificacoes'..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings:notifications " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir a 'Configuracao das notificacoes da barra de tarefas' " -ForegroundColor Green
        Write-Host "Para abrir o painel de notificacoes pressione 'Windows + N' " -ForegroundColor Green
        Write-Host "Aprenda configurar as notificacoes do Windows" -ForegroundColor Green
        Start-Process "ms-settings:notifications"
    }

    38 { 
         Write-Host "Abrir 'Plano de energia' classico..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows + R" -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir a 'Configuracoes de energia' " -ForegroundColor Green
        Write-Host "Para abrir a janela, digite 'Windows + R' " -ForegroundColor Green
        Write-Host "Em seguida digite 'powercfg.cpl'" -ForegroundColor Green
        Start-Process "powercfg.cpl"
    }
    39 { 
         Write-Host "Abrir 'Plano de energia' moderno..." -ForegroundColor Green
        Write-Host "Comando executado no terminal" -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir a 'Configuracoes de energia' moderno" -ForegroundColor Green
        Write-Host "Para abrir a janela, digite 'cmd' " -ForegroundColor Green
        Write-Host "Em seguida digite no terminal 'start ms-settings:powersleep'" -ForegroundColor Green
        Start-Process "ms-settings:powersleep"
    }
    40 { 
         Write-Host "Abrir 'Programas e recursos'..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: appwiz.cpl " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Desinstalar e alterar programas" -ForegroundColor Green
        Write-Host "Para abrir a janela, digite 'Windows + R' " -ForegroundColor Green
        Write-Host "Em seguida digite 'appwiz.cpl'" -ForegroundColor Green
        Start-Process "appwiz.cpl"
    }
    41 { 
         Write-Host "Abrir 'Programas padrao'..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: ms-settings:defaultapps " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Desinstalar e alterar programas" -ForegroundColor Green
        Write-Host "Para abrir a janela, digite 'Windows + R' " -ForegroundColor Green
        Write-Host "Em seguida digite 'ms-settings:defaultapps'" -ForegroundColor Green
        Start-Process "ms-settings:defaultapps"
    }
    42 { 
         Write-Host "Abrir 'Propriedades do sistema'..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > digite: sysdm.cpl " -ForegroundColor DarkYellow
        Write-Host "Objetivo: criar ponto de restauracao" -ForegroundColor Green
        Write-Host "Para abrir a janela, digite 'Windows + R' " -ForegroundColor Green
        Write-Host "Em seguida digite 'sysdm.cpl'" -ForegroundColor Green
        Start-Process "sysdm.cpl"
    }

                61 { 
        Write-Host "Abrir Fontes..." -ForegroundColor Green
        Write-Host "Comando (teclado): windows+R > shell:fonts " -ForegroundColor DarkYellow
        Write-Host "Objetivo: Abrir janela de fontes " -ForegroundColor Green
        Start-Process "shell:fonts"
    }

                
                # Bloco genérico para os que abrem o notepad (20 a 31)
                { $_ -ge 120 -and $_ -le 121 } {
                    Write-Host "Abrindo Bloco de Notas..." -ForegroundColor Green
                    Start-Process "notepad"
                }
                default { Write-Host "Comando ainda não implementado no switch." -ForegroundColor Gray }
            }
            
            Write-Host "`nPressione qualquer tecla para voltar..."
            $null = [System.Console]::ReadKey($true)
        }
    }
} while ($selecao -ne "0")
