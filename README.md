# Igreja APP

O aplicativo da sua igreja — um só app para muitas igrejas.

## Como funciona (teste v1)

1. **Login** — a pessoa coloca e-mail e senha. O app manda uma confirmação para o e-mail dela, ela confirma e volta para o app já logada. Depois de logada, ela cai direto na tela "O que você quer fazer?".
   - **Na v1 de teste a confirmação é simulada localmente** (botão "Já confirmei, entrar"). A confirmação real por e-mail via Supabase vem na próxima versão, igual ao login da Rede/Jarvis.
2. **Criar a igreja** — abre a aba de perfil da igreja: nome, cidade, endereço, nome do pastor e o cargo do líder (Pastor Presidente, Pastor, Bispo, Apóstolo, Presbítero, Evangelista ou Missionário). A foto da capa é padrão para todas as igrejas e ninguém edita. Para criar é preciso aceitar os termos de uso. Ao salvar, quem criou vira o dono/pastor titular: só ele edita, aprova e exclui, sem aprovação de ninguém. A igreja ganha link (`igreja.app/<nome>`) e QR Code, e ele entra direto na tela da igreja.
3. **Entrar em uma igreja** — busca pelo nome da igreja ou escaneia o QR Code: a tela de escaneamento abre a câmera (getUserMedia) com o quadro de mira e, abaixo, um campo para colar o link manualmente como alternativa. Ao ler o código ou colar o link, entra direto na igreja.
4. **Dentro da igreja** — capa com a foto padrão e o nome da igreja (não o nome do app), cidade e endereço; "Leitura de hoje" do plano cronológico de 1 ano com estudo do dia e Diário; tocando em "Continuar leitura" abre a tela de leitura dos 365 dias, organizada em ordem cronológica (não segue o livro, não é aleatória, sempre com ensinamento), com dia anterior/próximo e marcar como lida; o cartão "Próximo culto" mostra sempre a última postagem de culto do mural; Mural (Avisos, Cultos, Eventos, Pedidos de oração) com filtros e publicação; lista de membros com papéis.

## Plano de leitura (cronológico, não em sequência de livro)

A Bíblia inteira em 365 dias seguindo a cronologia da história: Criação → Queda → Dilúvio → Jó (no tempo dos patriarcas) → Abraão → Isaque → Jacó → José → Êxodo... A v1 traz os primeiros 60 dias completos e mais 15 dias de continuação; depois disso o app avisa que o plano continua sendo montado.

## Papéis

- **Pastor** — criou a igreja, é o dono, manda, edita, aprova e exclui.
- **Obreiro** — braço da igreja.
- **Discípulo** — membro.
- **Ovelha** — membro.

Quem entra numa igreja vira membro pendente até o pastor aprovar. O pastor vê os botões Aprovar e Excluir na lista de membros.

## Perfil do criador

Só quem criou a igreja edita o perfil dela (nome, cidade, endereço, pastor, cargo) e as cores do tema do app (Ciano, Azul, Verde, Roxo ou Vermelho). A foto da capa é padrão e ninguém edita.

## Primeira igreja (semente)

O app começa vazio: nenhuma igreja cadastrada. Quem cria a primeira igreja cadastra tudo dentro do app.

## Dados

Tudo local por enquanto (localStorage): contas, igrejas, membros, mural e diário ficam só no aparelho. A sincronização por conta via Supabase vem depois, igual ao Jarvis.

Nenhuma conta de teste: crie sua conta dentro do app.

## Paleta

Azul ciano com azul claro (referência 99Freelas): #0891b2, #22d3ee, #ecfeff, cartões brancos.

## Arquivos

- `index.html` — o app inteiro (telas por JS, sem recarregar a página)
- `manifest.json` — PWA
- `sw.js` — service worker (cache `igreja-app-v1`)
- `icon.svg` — ícone da igreja em ciano
