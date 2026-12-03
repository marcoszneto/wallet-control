# Wallet Control

Aplicativo de finanças pessoais que roda inteiro no navegador, num único arquivo (`index.html`). Não precisa de servidor, instalação nem cadastro, e começa em branco.

## O que ele faz

- **Lançamentos:** receitas, despesas e investimentos do mês, com categorias coloridas. Você também pode criar as suas categorias.
- **Resumo do mês:** quanto sobrou, quanto entrou, quanto foi gasto e investido, gráfico de gastos dia a dia e avisos (orçamento estourado, compras sem categoria, parcelas do próximo mês).
- **Faturas do cartão:** você solta o PDF da fatura e o app lê cada compra. A leitura foi validada com faturas do Bradesco; outros bancos podem precisar de ajustes no leitor.
  - O total da fatura entra sozinho nos lançamentos do mês do vencimento.
  - As parcelas que ainda faltam são previstas nos meses seguintes.
  - O app lembra a categoria de cada estabelecimento para as próximas faturas.
- **Sobra do mês:** o saldo de cada mês encerrado passa sozinho para o mês seguinte.
- **Orçamento** por categoria, **Metas** com quanto guardar por mês, e a visão do **Ano**.
- **Relatório em PDF** de faturas e despesas, com filtro de período e de cartão, e a escolha de quais seções incluir.

## Como usar

**Opção 1: no seu computador**
1. Baixe o projeto: botão **Code → Download ZIP** no GitHub.
2. Descompacte e abra o `index.html` no navegador (Chrome, Edge, Firefox ou Safari).

**Opção 2: pelo GitHub Pages (link para abrir de qualquer lugar)**
1. No repositório, vá em **Settings → Pages**.
2. Em *Source*, escolha a branch `main` e a pasta `/ (root)`.
3. Depois de alguns minutos, o app fica disponível em `https://<seu-usuario>.github.io/<nome-do-repositorio>/`.

É preciso estar conectado à internet, porque as fontes e as bibliotecas de PDF são carregadas da web.

## Onde ficam os dados

Os dados ficam salvos **somente no navegador** em que você usa o app (no `localStorage`). Na prática, isso quer dizer:

- Cada pessoa e cada navegador tem os próprios dados. Nada é enviado para servidor nenhum.
- Os dados de um computador não aparecem em outro computador nem no celular.
- Se você limpar os dados de navegação daquele site, perde o que lançou.

## Como fazer alterações

Todo o app está no `index.html`:

| Parte | Onde fica |
|---|---|
| Visual | Bloco `<style>`. As cores e medidas principais estão nas variáveis do `:root`. O guia completo do visual está em [`DESIGN.md`](DESIGN.md). |
| Funcionamento | Bloco `<script>` no fim do arquivo. |
| Categorias fixas | Constante `CATS`. |
| Cores das categorias | Constante `CORES`. |
| Reconhecimento automático de lojas | Lista `KW`. |
| Leitura do PDF da fatura | Funções `parseLinhas` e `metaFat`. |
| Relatório em PDF | Função `pdfDoc`. |

Bibliotecas usadas, todas carregadas por CDN:

- [pdf.js](https://mozilla.github.io/pdf.js/) para ler as faturas;
- [jsPDF](https://github.com/parallax/jsPDF) e [jsPDF-AutoTable](https://github.com/simonbengtsson/jsPDF-AutoTable) para gerar o relatório;
- as fontes Brygada 1918 e Onest, do Google Fonts.

## Observações

- O botão "Ler com Claude", usado para faturas difíceis, só aparece quando o app está aberto dentro do Claude. Nesta versão ele fica escondido.
- PDFs escaneados (só imagem, sem texto) não podem ser lidos.
