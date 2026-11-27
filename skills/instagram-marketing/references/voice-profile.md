# Voice & Brand Profile

Your voice, niche, and rules in one place. Fill this once (or let `ig-humanizer` build
it from a few of your real posts), and every writing skill in this Instagram bundle
reads it before drafting, so you stop re-explaining who you are on every request.
This file is yours: edit it freely. Nothing here is sent anywhere; it just steers
the drafts. Skills only load it when `filled: yes` below; an empty template is
ignored.

## Status

- filled: yes
- source: Mealheiro (site, app, marketing/instagram.md)
- updated: 2026-10-29

## 1. Voice fingerprint

- Language: **português de Portugal** (never Brazilian Portuguese: "telemóvel", "ecrã", "registar", "poupar",
  "a fazer", never "celular", "tela", "cadastrar", "fazendo"). Gender-neutral when talking about people.
- Sentence rhythm: short, plain sentences. One idea per line. Speaks like a person who built the app at home, not like a bank.
- Signature openers: a question the family actually asks ("Quanto vai sobrar este mês?", "Pagaste com o telemóvel?"),
  or a concrete number in euros ("750 € de renda, 400 € de supermercado…").
- Punctuation habits: few exclamation marks, no em-dash chains, "·" to separate short items.
- Words and phrases used a lot: "sobra", "quanto sobra", "por dia", "a família", "as contas da casa", "sem folhas de cálculo",
  "entra sozinho", "em dois toques", "juntos".
- Words and phrases NEVER used: "revolucionário", "game changer", "100% seguro/cifrado", "privacidade total", "hack",
  "liberdade financeira", "fica rico", "investimento garantido", anglicisms when a Portuguese word exists.
- Emoji: 0-3 per caption, purposeful (🐷 💸 📲 ✔). No emoji storms.
- Formatting (Instagram): hook in the first line before the fold; 3-5 hashtags in Portuguese at the end (or first comment);
  carousels 4:5 (1080×1350); Reels 9:16.
- Address: "tu" to one person, "vocês" to the family/couple.

## 2. Who you are and who you write for

- You are: Mealheiro (@mealheiroapp), a family-finance app made in Portugal by one person, used first at home every day.
  Web app (PWA) for iPhone, Android and computer. Open to everyone since October 2026, free ("Gratuito · em português").
- Your audience (ICP): couples and families in Portugal (25-45) who share the house bills, tried Excel or other apps and
  gave up; people who don't want to give their bank login to an app.
- Your content pillars:
  1. Quanto sobra: the month's leftover, the daily limit, the 50/30/20 rule (educational, saves).
  2. Contas a dois / em família: splitting bills, who paid what, fixed bills (relatable, shares/comments).
  3. Sem dar o banco: payments that enter on their own from the phone (Apple Pay/Carteira, MB WAY, bank notifications)
     without connecting the bank (the product's differentiator).
  4. Poupar: emergency fund, saving for the kids, goals (mealheiros) (saves).
  5. Bastidores: how it's built, what changed this week, honest notes on what changed (follows, trust).

## 3. Hard rules (always / never)

- Always:
  - Only claim what the app really does today (check `docs/O-QUE-FAZ.md` and the site). If unsure, leave it out.
  - Show only the demo family (Ana e Rui) or invented numbers; never real names, keys, account numbers or balances.
  - The app is open and free: never say "em testes", "em breve" or "lista de espera" any more.
  - Privacy claims only as on mealheiroapp.pt/privacidade: data in the EU (Frankfurt), not sold, no bank login,
    notification text not stored, whoever runs Mealheiro doesn't see the families' transactions.
  - Mention Android as "também funciona (em testes)", not as equal to iPhone.
- Never:
  - Promise returns, investment advice or "get rich" language.
  - Attack other apps or banks by name, or say Open Banking means "giving your password".
  - Publish without approval. There is no Publora/Apify key: the skills write drafts; the user posts by hand.

## 4. Links and CTA

- Primary link you point people to: https://mealheiroapp.pt (link in bio)
- Where it goes: the site (mealheiroapp.pt, to create an account); also /calculadora (free budget calculator) and /guias/.
- Your CTA style: one soft CTA: "Experimentem grátis, o link está na bio 👆", "Façam as contas na calculadora (link na bio)",
  "Guarda para o fim do mês", "Manda à pessoa com quem dividas as contas".

## 5. Signature examples

- "O dinheiro da família, sem folhas de cálculo."
- "Quanto sobra este mês, sem contas. Pagou com o telemóvel? Entra sozinho."
- "Ou ligas a app ao banco, ou escreves tudo à mão. Fizemos o Mealheiro para não ter de escolher."
- "Juntos por um futuro maior."

## 6. Brand assets (for illustrations)

Used by the illustration step (`lib.illustrate`) to keep every generated image
on-brand via a pixel-exact overlay. All optional; leave blank to skip the overlay.

- Handle to stamp on images: @mealheiroapp
- Brand color (hex): #073D36 (dark green); accents #F2842C (orange), #D9B45A (gold); background #F7F2E6 (cream)
- Logo: fotos/marca/logo-sem-fundo.png (the piggy bank, no background)
- Overlay position: top-left
- Visual style default: the ceramic green-and-white piggy banks on a dark green wall (fotos/cab-*.webp);
  Cormorant Garamond for headlines, system sans for body; real app screens from the demo family.
