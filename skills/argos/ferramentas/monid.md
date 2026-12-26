# Ferramenta: Monid (endpoints de dados via MCP)

> Usada por: todos os coletores da Fase 2 (com verba aprovada), Estrategista de Fontes
> (descoberta de capacidade, grátis). **Opcional e paga à parte.** Só entra se a pessoa já
> tiver o Monid conectado e aprovar a verba. Os preços citados aqui são de jul–ago/2026:
> confira no `inspect` antes de usar.

## O que é

Marketplace de endpoints de dados acessado por MCP: scraping gerenciado, dados de redes
sociais (Reddit, X, TikTok, LinkedIn, Instagram, YouTube), SERP, enriquecimento de
pessoas/empresas e centenas de outros. A execução acontece na infraestrutura deles —
**funciona mesmo em ambiente com egress restrito**, o que a torna a via principal de
dados sociais/estruturados no ambiente remoto.

## Fluxo obrigatório: discover → inspect → run

```
1. monid_discover  (GRÁTIS)  query curta: "reddit posts", "linkedin post search",
                             "serp google", "company enrichment"
2. monid_inspect   (GRÁTIS)  esquema de entrada/saída + preço exato do endpoint
3. monid_run       (PAGO)    executa; assíncrono → monid_get_run para o resultado
```

Regras do fluxo:

- **Descobrir SEMPRE antes de assumir que não existe endpoint.** O catálogo é grande e
  muda; a query de discovery é barata em tempo e custa zero.
- **Inspecionar SEMPRE antes de rodar**: o preço por chamada/resultado vem no inspect;
  é ele que entra na conta do orçamento.
- **Preferir endpoints `verified`** e com `pricing_predictability` alta quando houver
  equivalentes (o discovery retorna o score).

## Controle de custo (inegociável)

1. O plano de pesquisa define o **orçamento de dados pagos** (em US$), aprovado pelo
   humano no Gate G1 (`protocolos/hitl.md`). Teto absoluto: o saldo da carteira
   (`monid_balance` na sonda de capacidade).
2. Cada coletor recebe sua fatia por sub-questão; execução que estouraria a fatia →
   volta ao Orquestrador, não roda.
3. **Todo `monid_run` é registrado no diário**: endpoint, custo unitário, nº de
   resultados, custo total, sub-questão atendida. Total acumulado visível a cada rodada.
4. Ordem de preferência por custo: endpoint PER_CALL barato (ex.: ~US$ 0,0015) para
   sondagens; PER_RESULT (ex.: ~US$ 0,006/item) com `limit` explícito para lotes.
   NUNCA rodar lote sem limitar o número de resultados.

## Proveniência de achados Monid

Dado que vem de endpoint é dado INTERMEDIADO — o registro exige:

```markdown
- **Instrumento**: monid(/provider/endpoint) — custo: US$ x,xxxx
- **Origem real do dado**: [a plataforma raspada: ex. Reddit, r/subreddit, post-id, autor, data]
- **Data da extração**: AAAA-MM-DD
```

O rating Admiralty avalia a **origem real** (o post do Reddit, o perfil do LinkedIn),
não o Monid — o endpoint é transporte. Item sem origem real identificável no payload →
flag `origem-nao-localizada` (rebaixa credibilidade, como manda o protocolo de fontes).

## Usos típicos por coletor

| Coletor | Endpoints úteis (descobrir a cada uso — o catálogo muda) |
|---|---|
| Sinais Sociais | busca/feed de Reddit, X, TikTok, LinkedIn posts, YouTube (transcrições/comentários) |
| Web | SERP estruturada; scraping gerenciado de página bloqueada para acesso direto |
| Dados | enriquecimento de empresas; datasets de mercado disponíveis como endpoint |
| Primárias | scraping de registros públicos quando o portal bloqueia acesso direto |
| Contraditório | mesmos canais sociais com vocabulário invertido (reviews negativos, críticas) |

## Limitações e cuidados

- **Qualidade varia por provider**: payload de scraper de terceiro pode vir incompleto
  ou defasado. Amostrar antes de confiar em lote (rodar 1–2, inspecionar, depois escalar).
- **Dados sociais são voláteis**: post apagado depois da coleta continua citável (com
  data de extração) mas fica `nao-verificavel-posteriormente` — o Verificador da Fase 5
  trata snapshot do payload como evidência da existência.
- **Privacidade**: usar apenas dados públicos; enriquecimento de pessoas físicas só
  quando a sub-questão exigir figuras públicas em contexto público.
- Saldo é finito: pesquisa que projeta estourar o saldo → o humano decide (recarregar,
  cortar, substituir por canal grátis) ANTES da coleta, não durante.
