<#
Script: Caçador de SPERTs v1.5 revisão 2.ps1
Responsável: Miguel Neto
Data: 11/08/2026

Histórico de Versões:
1.0 - Busca e cópia automática de logs para a pasta Downloads.
1.1 - Inclusão de pausa final para manter a tela do terminal aberta.
1.2 - Listagem prévia de arquivos e confirmação (S/N) antes de copiar.
1.3 - Definição do nome oficial da automação (Caçador de SPERTs).
1.4 - Forçado o padrão UTF-8 para correção de caracteres e acentuações.
1.5 - Mantida a fórmula operacional da versão 1.4, com validações simples de
      origem, destino, pesquisa vazia, arquivo existente, erro de cópia, opção
      para realizar uma nova busca e validação obrigatória das respostas S/N.
#>

# 0. Força o PowerShell a exibir acentos corretamente
[console]::InputEncoding = [console]::OutputEncoding = [System.Text.Encoding]::UTF8

# Função usada por todas as perguntas que aceitam somente S ou N
function Ler-RespostaSimNao {
    param (
        [string]$Pergunta
    )

    do {
        $resposta = (Read-Host "$Pergunta (S/N)").Trim()

        if ($resposta -ne 'S' -and $resposta -ne 'N') {
            Write-Host "Resposta inválida. Digite somente S para Sim ou N para Não." -ForegroundColor Yellow
        }
    } while ($resposta -ne 'S' -and $resposta -ne 'N')

    return $resposta
}

# 1. Entra no diretório especificado
if (-not (Test-Path -Path "C:\SpertFTP\Arquivos_de_Log" -PathType Container)) {
    Write-Host "A pasta de origem não foi encontrada: C:\SpertFTP\Arquivos_de_Log" -ForegroundColor Red
    Read-Host "Pressione ENTER para fechar a janela"
    return
}

Set-Location -Path "C:\SpertFTP\Arquivos_de_Log"

do {
    # 2. Espera que o usuário coloque o texto
    $nomeOscilografia = Read-Host "Digite o nome da oscilografia"

    if ([string]::IsNullOrWhiteSpace($nomeOscilografia)) {
        Write-Host "O nome da oscilografia não pode ficar vazio." -ForegroundColor Red
    }
    else {
        # 3. Usa o Get-ChildItem para procurar o arquivo
        $arquivosEncontrados = Get-ChildItem -Path . -Filter "$nomeOscilografia*" -File

        # 4. Verifica se o arquivo foi encontrado
        if ($arquivosEncontrados) {
            Write-Host "Arquivo(s) encontrado(s):" -ForegroundColor Green

            # Lista todos os arquivos encontrados para o usuário ver
            foreach ($arquivo in $arquivosEncontrados) {
                Write-Host "- $($arquivo.Name)" -ForegroundColor Green
            }

            Write-Host ""

            # 5. Pergunta se o usuário deseja prosseguir
            $confirmacao = Ler-RespostaSimNao "Deseja prosseguir com a cópia para a pasta Downloads?"

            if ($confirmacao -eq 'S') {
                # 6. Faz a cópia caso o usuário confirme
                if (-not (Test-Path -Path "C:\Users\root\Downloads" -PathType Container)) {
                    Write-Host "A pasta de destino não foi encontrada: C:\Users\root\Downloads" -ForegroundColor Red
                }
                else {
                    try {
                        foreach ($arquivo in $arquivosEncontrados) {
                            $arquivoDestino = Join-Path -Path "C:\Users\root\Downloads" -ChildPath $arquivo.Name

                            if (Test-Path -Path $arquivoDestino -PathType Leaf) {
                                Write-Host "O arquivo já existe na pasta de destino e não será copiado: $($arquivo.Name)" -ForegroundColor Yellow
                            }
                            else {
                                Copy-Item -Path $arquivo.FullName -Destination "C:\Users\root\Downloads\" -ErrorAction Stop
                                Write-Host "Arquivo copiado: $($arquivo.Name)" -ForegroundColor Green
                            }
                        }
                        Write-Host "Verificação e cópia concluídas!" -ForegroundColor Cyan
                    }
                    catch {
                        Write-Host "Não foi possível concluir a cópia: $($_.Exception.Message)" -ForegroundColor Red
                    }
                }
            }
            else {
                Write-Host "Operação de cópia cancelada pelo usuário." -ForegroundColor Yellow
            }
        }
        else {
            Write-Host "Nenhum arquivo encontrado com o nome: $nomeOscilografia" -ForegroundColor Red
        }
    }

    Write-Host ""
    $novaBusca = Ler-RespostaSimNao "Deseja procurar outro arquivo?"
    Write-Host ""
} while ($novaBusca -eq 'S')

# 7. Evita que a janela do PowerShell feche automaticamente
Write-Host ""
Read-Host "Pressione ENTER para fechar a janela"