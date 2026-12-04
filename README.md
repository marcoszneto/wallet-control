# Wallet Control

Aplicativo de finanças pessoais que roda no navegador, num único arquivo (`index.html`), com uma conta para cada pessoa. Cada conta começa em branco.

## O que ele faz

- **Lançamentos:** receitas, despesas e investimentos do mês, com categorias coloridas. Você também pode criar as suas categorias.
- **Resumo do mês:** quanto sobrou, quanto entrou, quanto foi gasto e investido, gráfico de gastos dia a dia e avisos (orçamento estourado, compras sem categoria, parcelas do próximo mês).
- **Faturas do cartão:** você solta o PDF da fatura e o app lê cada compra. A leitura foi validada com faturas do Bradesco; outros bancos podem precisar de ajustes no leitor.
  - O total da fatura entra sozinho nos lançamentos do mês do vencimento.
  - As parcelas que ainda faltam são previstas nos meses seguintes.
  - O app lembra a categoria de cada estabelecimento para as próximas faturas.
- **Sobra do mês:** o saldo de cada mês encerrado passa sozinho para o mês seguinte.
- **Metas:** quanto guardar por mês para cada objetivo.
- **Ano:** o ano inteiro mês a mês.
- **Configurações** (pelo seu perfil, no canto do menu):
  - **Perfil:** foto (você arrasta e dá zoom para escolher o enquadramento; aparece em 40×40 px no menu e grande no perfil), nome de exibição e troca de senha. Ao lado ficam as estatísticas da conta: data de criação, total que já entrou e saiu, investido, saldo acumulado, lançamentos, faturas, maior gasto, parcelas previstas e metas. O nome de usuário é escolhido no cadastro e fica fixo (só quem administra o Supabase pode alterá-lo);
  - **Categorias:** crie, renomeie, troque a cor ou exclua qualquer categoria, inclusive as padrão. Cada uma pode ter as próprias subcategorias (por exemplo, Alimentação › Mercado, Restaurante). As subcategorias aparecem para escolher nos lançamentos.
- **Relatório em PDF** de faturas e despesas, com filtro de período e de cartão, e a escolha de quais seções incluir.

## Como usar

**Opção 1: no seu computador**
1. Baixe o projeto: botão **Code → Download ZIP** no GitHub.
2. Descompacte e abra o `index.html` no navegador (Chrome, Edge, Firefox ou Safari).

**Opção 2: pelo GitHub Pages (link para abrir de qualquer lugar)**
1. No repositório, vá em **Settings → Pages**.
2. Em *Source*, escolha a branch `main` e a pasta `/ (root)`.
3. Depois de alguns minutos, o app fica disponível em `https://<seu-usuario>.github.io/<nome-do-repositorio>/`.

É preciso estar conectado à internet, porque as contas, as fontes e as bibliotecas de PDF vêm da web.

## Contas e onde ficam os dados

Cada pessoa cria a própria conta com nome de usuário, e-mail e senha, e pode entrar tanto pelo e-mail quanto pelo nome de usuário. Os dados ficam num banco de dados no [Supabase](https://supabase.com): Ao lado da tela de entrar aparece um cartão com a última conta usada naquele navegador (foto, nome e usuário; guarda até 4 contas, trocadas pelas setas). Basta clicar no cartão e digitar a senha. A senha e o e-mail nunca ficam salvos, e o × tira a conta da lista.

- cada conta só enxerga e altera os próprios lançamentos, faturas, metas e orçamento. Isso é garantido pelas regras do próprio banco (Row Level Security), não só pelo app;
- os dados acompanham a conta, então a pessoa entra de qualquer computador ou celular e encontra tudo;
- se havia lançamentos salvos no navegador antes das contas existirem, o app oferece levá-los para a conta no primeiro acesso.

### Configurar o Supabase (uma vez só)

1. **Criar as tabelas:** no painel do Supabase, abra **SQL Editor**, cole o conteúdo de [`supabase.sql`](supabase.sql) e clique em **Run**. Sempre que o arquivo for atualizado, rode de novo: ele pode ser executado mais de uma vez sem perder dados.
2. **Permitir criar conta sem e-mail de confirmação:** em **Authentication → Sign In / Providers → Email**, desligue **Confirm email** e salve.
   Sem um servidor de e-mail próprio (SMTP), o Supabase só envia e-mails para membros da equipe do projeto, então as outras pessoas não receberiam a confirmação.
3. **Endereço do app:** em **Authentication → URL Configuration**, coloque em **Site URL** o endereço onde o app fica, por exemplo `https://marcoszneto.github.io/wallet-control/`, e adicione o mesmo endereço em **Redirect URLs**.
4. **Opcional, para "Esqueci minha senha" funcionar para todos:** configure um SMTP próprio em **Authentication → Emails → SMTP Settings**. Serviços como Resend ou Brevo têm plano gratuito.

### Usar o seu próprio projeto do Supabase

Quem fizer uma cópia do projeto pode apontar para o próprio banco: no `index.html`, troque as constantes `SUPABASE_URL` e `SUPABASE_KEY` pela URL do seu projeto e pela sua **Publishable key** (**Project Settings → API Keys**) e siga os passos acima. Nunca coloque a chave *secret* ou *service_role* no código.

Limites do plano gratuito do Supabase: projetos sem uso por uma semana são pausados (é só reativar no painel) e não há backup automático.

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
| Contas e banco de dados | Constantes `SUPABASE_URL` e `SUPABASE_KEY` e funções `telaAuth` e `carregar`. Tabela e regras em `supabase.sql`. |

Bibliotecas usadas, todas carregadas por CDN:

- [supabase-js](https://github.com/supabase/supabase-js) para as contas e o banco de dados;
- [pdf.js](https://mozilla.github.io/pdf.js/) para ler as faturas;
- [jsPDF](https://github.com/parallax/jsPDF) e [jsPDF-AutoTable](https://github.com/simonbengtsson/jsPDF-AutoTable) para gerar o relatório;
- as fontes Brygada 1918 e Onest, do Google Fonts.

## Observações

- O botão "Ler com Claude", usado para faturas difíceis, só aparece quando o app está aberto dentro do Claude. Nesta versão ele fica escondido.
- PDFs escaneados (só imagem, sem texto) não podem ser lidos.
