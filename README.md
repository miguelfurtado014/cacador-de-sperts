# Caçador de SPERTs

Utilitário em PowerShell para buscar arquivos pelo início do nome em uma pasta e copiar os resultados para outra, mediante confirmação.

## Requisitos

- Windows com PowerShell e um terminal interativo.
- Acesso de leitura à pasta de origem e de gravação na pasta de destino.
- As duas pastas devem existir. O script vem configurado para ler de `C:\SpertFTP\Arquivos_de_Log` e copiar para `C:\Users\root\Downloads`. Se a sua máquina usa outros caminhos, ajuste todas as ocorrências desses caminhos no script.

## Como executar

Baixe o arquivo `Cacador de SPERTs v1.5.ps1`, abra o PowerShell na pasta onde o salvou e execute:

```powershell
& ".\Cacador de SPERTs v1.5.ps1"
```

Se a execução estiver bloqueada pela política da máquina, consulte o administrador responsável.

## Como funciona

1. Digite o nome do arquivo ou os primeiros caracteres do nome. Por exemplo, `relatorio` encontra `relatorio-janeiro.pdf` e `relatorio-fevereiro.xlsx`. A busca considera arquivos de qualquer extensão diretamente na pasta de origem.
2. Confira a lista. Responda `S` para copiar os arquivos encontrados ou `N` para cancelar a cópia.
3. O script informa quais arquivos já existem no destino e pula esses arquivos. Se uma cópia falhar, ele exibe o erro.
4. Na pergunta sobre uma nova busca, responda `S` para pesquisar outro arquivo ou `N` para encerrar. Depois, pressione Enter para fechar.

Na versão atual, o campo de busca aparece como «Digite o nome da oscilografia». Você pode informar o prefixo de qualquer arquivo.

As perguntas de confirmação aceitam apenas `S` ou `N`, inclusive em minúsculas. Uma resposta inválida gera um aviso e a mesma pergunta é repetida.
