# Metodologia: Sinais Sociais em Janela Temporal

> Playbook do Pesquisador de Sinais Sociais (Fase 2). Adaptado da
> [last30days-skill](https://github.com/mvanhorn/last30days-skill) (MIT) — generalizada:
> a janela NÃO é fixa em 30 dias, é **definida no brief** (campo "janela de recência").
> A skill original é um motor Python multi-plataforma (15+
> canais); os métodos dela estão portados aqui como protocolo, executável com a skill
> instalada (local) OU via Monid + busca nativa (remoto).

## A tese (da skill original, e nossa)

"Pesquisar pessoas, não editores." Para perguntas sobre o AGORA — sentimento, adoção
real, problemas emergentes, hype vs. uso — o sinal está em comunidades e redes
(Reddit, X, HN, TikTok, LinkedIn, YouTube), não no que a imprensa já digeriu. Esse
sinal tem confiabilidade individual BAIXA (rating típico C/D) e valor AGREGADO alto:
padrão de 40 relatos independentes é evidência; 1 post não é.

## O processo em 6 passos

### 1. Herdar a janela do brief

`janela de recência` do brief (ex.: últimos 90 dias; 2024–2026; desde o evento X).
Toda query e todo filtro usam a janela. Achado fora da janela só entra como contexto
marcado (`fora-da-janela`).

### 2. Resolver alvos ANTES de buscar (o "segredo" nº 1 da skill)

Buscar às cegas em rede social devolve ruído. Primeiro, resolver os endereços do tema:

- subreddits certos (inclusive os pequenos e específicos — descoberta via busca
  "reddit + tema" e via os próprios posts)
- handles/contas X, LinkedIn e YouTube que importam (praticantes, críticos, insiders)
- hashtags e vocabulário nativo de cada plataforma (o termo que a comunidade usa,
  não o termo oficial)
- espaços de nicho: fóruns dedicados, Discords públicos, HN

A resolução é um mini-passo de coleta registrado no diário (lista de alvos + como
foram achados).

### 3. Coletar por alvo, multi-plataforma

Por alvo resolvido, na janela: posts + **comentários** (onde mora o sinal de verdade),
threads de crítica, perguntas recorrentes, números autodeclarados.

Execução por ambiente (a sonda de capacidade decide):
- **Local com last30days instalada**: usar a skill (motor cobre 15+ canais, scoring e
  clustering prontos); passar a janela via parâmetro/`--as-of`.
- **Remoto**: Monid (endpoints de Reddit/X/TikTok/LinkedIn/YouTube — descobrir e
  inspecionar antes; verba do orçamento de dados) + WebSearch com operadores de
  data/site como complemento.

### 4. Pontuar cada achado (scoring da skill, adaptado)

`engajamento` (votos/likes/replies, normalizado pelo tamanho do espaço) ×
`recência` (posição na janela) × `relevância` (ataca a sub-questão?) +
marcação de `momentum` (tema crescendo, estável ou morrendo dentro da janela — 
comparar a densidade de menções no início vs. fim da janela).

### 5. Fundir clusters (o "segredo" nº 2)

A mesma história/claim ecoando em N plataformas = **1 sinal** com N ocorrências
(mesma lógica anti-circularidade do Auditor: rastrear o post originador). Registrar o
cluster: originador, réplicas, alcance total. Sinal genuinamente independente (relatos
distintos da mesma experiência) = corroboração real — anotar a diferença.

### 6. Entregar como agregado + exemplares

A saída NÃO é um dump de posts. É:

```markdown
#### Sinal (janela: [..])
- **Padrão observado**: [ex.: reclamação recorrente de X; 34 relatos independentes
  em 4 espaços; momentum: crescendo]
- **Exemplares** (3–5, os melhores): trecho literal + plataforma + espaço + autor +
  data + link/ID + engajamento
- **Cluster?**: originador + eco, ou relatos independentes
- **Contra-sinal**: [o que a mesma comunidade diz no sentido oposto — SEMPRE buscar]
- **Instrumento**: skill(last30days) | monid(endpoint) | websearch
- **Flags**: amostra-pequena | espaco-unico | possivel-astroturfing | nenhum
```

## Limites de confiança (inegociáveis)

- Sinal social isolado NUNCA sustenta conclusão `estabelecida` — teto `hipotese`/
  `provavel` conforme volume, independência e convergência com outras modalidades.
- Vulnerável a astroturfing e brigading: contas novas, padrões coordenados, linguagem
  idêntica → flag `possivel-astroturfing` e desconto pesado.
- Auto-seleção estrutural: quem posta não é amostra de quem usa (o furioso e o fã
  postam; o satisfeito silencioso não). O Sintetizador trata como evidência de
  EXISTÊNCIA e TEXTURA do fenômeno, não de prevalência — prevalência pede o
  Pesquisador de Dados.
