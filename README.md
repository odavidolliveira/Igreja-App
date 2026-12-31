# Igreja APP

O aplicativo da sua igreja — um só app para muitas igrejas.

## Como funciona

1. **Login** — o app sempre abre na tela de login, nunca entra sozinho. A pessoa coloca e-mail e senha e entra. Tem "Salvar login": marcado, na próxima vez a tela já vem com o e-mail dela e "Olá, nome" — é só tocar em Entrar, sem digitar a senha de novo. Sem marcar, a tela vem vazia e ela digita tudo de novo. "Sair" volta ao login e limpa a sessão de verdade. A conta é criada no Supabase (igual à Rede/Jarvis): o app manda um e-mail de confirmação de verdade. O botão "Já confirmei, entrar" é um atalho para o e-mail: toca nele, abre o e-mail, toca no link de confirmação e volta para o app já na tela "O que você quer fazer?" — ou, se já tem uma igreja salva, direto na interface da igreja. Se errar a senha, tem "Esqueci a senha": toca, recebe um link no e-mail, o link abre o app na tela de senha nova, confirma e já está com a senha nova — igual ao Facebook, funciona em qualquer celular ou computador, porque tudo fica salvo na conta, não no aparelho. Depois de logada, ela cai direto na tela "O que você quer fazer?" (ou na igreja salva). Se tentar criar uma conta com um e-mail que já tem conta, o app avisa "Essa conta já existe. Entra com ela." e volta para o login — nunca fica preso na tela de confirmação esperando um e-mail que não vai chegar.
2. **Criar a igreja** — abre a aba de perfil da igreja: nome, cidade, endereço, ministério, nome do pastor e o cargo do líder (Pastor Presidente, Pastor, Bispo, Apóstolo, Presbítero, Evangelista ou Missionário). A foto da capa é escolhida da galeria por quem cria a igreja. Para criar é preciso aceitar os termos de uso (tocando em "termos de uso" dá para ler tudo antes de aceitar). Ao salvar, quem criou vira o dono/pastor titular: só ele edita, aprova e exclui, sem aprovação de ninguém. A igreja ganha link (`igreja.app/<nome>`) e QR Code, e ele entra direto na tela da igreja.
3. **Entrar em uma igreja** — busca pelo nome da igreja ou escaneia o QR Code: a tela de escaneamento abre a câmera (getUserMedia) com o quadro de mira e, abaixo, um campo para colar o link manualmente como alternativa. Ao ler o código ou colar o link, entra direto na igreja.
4. **Dentro da igreja** — capa com a foto escolhida da galeria e o nome da igreja (não o nome do app), cidade e endereço; "Leitura de hoje" do plano cronológico de 1 ano com estudo do dia e Diário; tocando em "Continuar leitura" abre a tela de leitura dos 365 dias, organizada em ordem cronológica (não segue o livro, não é aleatória, sempre com ensinamento), com dia anterior/próximo e marcar como lida; o cartão "Próximo culto" mostra sempre a última postagem de culto do mural; Mural (Avisos, Cultos, Eventos, Pedidos de oração) com filtros e publicação; lista de membros com papéis.

## Plano de leitura (cronológico, não em sequência de livro)

A Bíblia inteira em 365 dias seguindo a cronologia da história: Criação → Queda → Dilúvio → Jó (no tempo dos patriarcas) → Abraão → Isaque → Jacó → José → Êxodo... A v1 traz os primeiros 60 dias completos e mais 15 dias de continuação; depois disso o app avisa que o plano continua sendo montado.

## Papéis

- **Pastor** — criou a igreja, é o dono, manda, edita, aprova e exclui.
- **Obreiro** — braço da igreja.
- **Discípulo** — membro.
- **Ovelha** — membro.

Quem entra numa igreja vira membro pendente até o pastor aprovar. O pastor vê os botões Aprovar e Excluir na lista de membros.

## Perfil do criador

Só quem criou a igreja edita o perfil dela (nome, cidade, endereço, ministério, pastor, cargo, foto da capa) e as cores do tema do app (Ciano, Azul, Verde, Roxo ou Vermelho).

## Primeira igreja (semente)

O app começa vazio: nenhuma igreja cadastrada. Quem cria a primeira igreja cadastra tudo dentro do app.

## Dados (Supabase — conta por conta)

Nada fica no aparelho: igrejas, membros, mural, diário e leituras marcadas ficam no Supabase, na conta de quem está logado. Se a pessoa sai da conta e entra com outra, vem os dados da outra conta — cada conta só vê os seus dados (diário e leituras marcadas são só da própria conta; o perfil da igreja só o dono edita).

**Antes de testar, rode o SQL uma vez:** abra o arquivo `SUPABASE-IGREJA.sql`, copie tudo e cole no Supabase SQL Editor (mesmo projeto da Rede/Jarvis) e rode. Ele primeiro apaga as 6 tabelas antigas e cria tudo de novo: `igreja_perfis`, `igreja_igrejas`, `igreja_membros`, `igreja_posts`, `igreja_diario` e `igreja_lidas`, com segurança por linha (RLS): igrejas são visíveis para contas logadas, só o dono edita ou apaga; membros só o dono aprova ou exclui; diário e leituras só a própria conta vê.

**Contas antigas:** as contas criadas antes precisam ser criadas de novo dentro do app, porque agora a conta e os dados vivem no Supabase com confirmação por e-mail. Nada do que estava só no aparelho vem junto.

Nenhuma conta pronta: crie sua conta dentro do app.

## Paleta

Azul ciano com azul claro (referência 99Freelas): #0891b2, #22d3ee, #ecfeff, cartões brancos.

## Arquivos

- `index.html` — o app inteiro (telas por JS, sem recarregar a página)
- `SUPABASE-IGREJA.sql` — tabelas e segurança (RLS) para rodar uma vez no Supabase SQL Editor
- `manifest.json` — PWA
- `sw.js` — service worker (cache `igreja-app-v2`, busca na rede primeiro)
- `icon.svg` — ícone da igreja em ciano
