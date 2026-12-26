# Camada de Ferramentas de Coleta

> Lida por: Estrategista de Fontes (Fase 1, ao montar o plano), todos os coletores
> (Fase 2), Orquestrador (sonda de capacidade). Esta pasta responde: **com que
> instrumento cada tipo de coleta é executado**, em cada ambiente de execução.

## Princípio

O pipeline define O QUE coletar (árvore, plano, protocolos); esta camada define COM QUE
FERRAMENTA. A escolha é por adequação ao canal + custo + ambiente — nunca por hábito.
Toda ferramenta usada é registrada na proveniência do achado (campo `instrumento`),
porque o instrumento afeta a confiança (um snapshot Scrapling é mais auditável que um
resumo de busca).

## As quatro ferramentas

Só a primeira é necessária. Sem Monid e sem Scrapling, o pipeline roda inteiro com busca
e leitura nativas, e o plano registra o que isso limita.

| Ferramenta | O que é | Custo | Doc |
|---|---|---|---|
| **Busca + leitura nativas** (WebSearch/WebFetch) | Busca web e leitura de páginas, executadas server-side | incluído | — |
| **Monid** (MCP, opcional) | Marketplace de endpoints de dados: social, SERP, enriquecimento, scraping gerenciado | créditos (US$ ~0,001–0,02/chamada) | `monid.md` |
| **Scrapling** (Python, opcional) | Extração direta: HTTP, browser dinâmico, seletores adaptativos, spiders | grátis | `scrapling.md` |
| **Sinais sociais em janela temporal** (metodologia) | Playbook de coleta em comunidades/redes num prazo do brief (adaptado da last30days-skill) | depende do canal | `sinais-sociais-janela-temporal.md` |

## Matriz de decisão: canal → ferramenta

| Canal / necessidade | 1ª escolha | Fallback |
|---|---|---|
| Busca ampla (descoberta) | WebSearch | Monid (endpoint SERP) |
| Ler uma página/documento público | WebFetch | Scrapling `Fetcher` → Monid scraping |
| Página que monta o conteúdo com JS | Scrapling `DynamicFetcher` | Monid (scraping gerenciado) |
| Página que recusa leitura automática | outra fonte com a mesma informação | pedir o conteúdo à pessoa, ou registrar `inacessivel` |
| Reddit, X, TikTok, LinkedIn, YouTube (dados estruturados) | Monid (endpoints dedicados) | metodologia de sinais sociais via busca |
| Extração em lote (N páginas do mesmo site) | Scrapling (spider + seletores) | Monid por item |
| Séries/tabelas de portais oficiais | WebFetch → download direto | Scrapling |
| Snapshot auditável de página volátil | Scrapling (salvar HTML) | WebFetch (registrar data/hora + citação literal) |

## Ambiente de execução importa — a Sonda de Capacidade

As ferramentas disponíveis mudam conforme onde o pipeline roda. **Na Fase 1, antes de
fechar o plano, o Orquestrador executa a sonda de capacidade** e anexa o resultado ao
plano (seção "Capacidade de coleta"):

1. Busca e leitura nativas funcionam? (1 query e 1 página de teste.) Teste também
   DENTRO de um subagente, se o ambiente tiver subagentes: a leitura pode funcionar na
   conversa principal e ser recusada nos coletores
2. Monid conectado? (`monid_balance` — grátis; registrar saldo, que vira teto do
   orçamento de dados pagos)
3. Egress direto aberto? (probe HTTPS em 3–5 hosts típicos do tema, incluindo os hosts
   primários previsíveis: fichas legislativas, diários oficiais, reguladores, órgãos de
   estatística) → define se
   Scrapling opera pleno, parcial ou nada
4. Chaves/skills extras presentes? (ex.: last30days instalada localmente)

A sonda não é coleta: roda antes da aprovação, e o que ela devolver não entra como achado.
Sem Scrapling instalado, pule o item 3. Se a rede do ambiente recusar endereços, registre
e não fique testando outros.

Resultados típicos:

| Ambiente | Capacidade típica |
|---|---|
| Claude Code local (máquina do usuário) | Tudo pleno: Scrapling pleno, skills locais, Monid se conectado |
| Remoto com política de rede aberta | Igual ao local (sem skills da máquina do usuário) |
| Remoto com allowlist estreita | Busca nativa + Monid plenos; Scrapling limitado aos hosts permitidos; sinais sociais VIA MONID |

O plano só designa ferramenta que a sonda confirmou. Ferramenta indisponível que faria
diferença → registrada como limitação no plano e herdada pelo relatório (transparência
de método).

## Regras transversais

1. **Proveniência estendida**: todo achado registra `instrumento: websearch | webfetch |
   monid(<endpoint>) | scrapling(<fetcher>) | skill(<nome>)`.
2. **Custo pago é orçado ANTES**: chamadas Monid saem do "orçamento de dados pagos"
   definido no plano e aprovado pelo humano (ver `protocolos/hitl.md`). Sem verba
   aprovada, não há execução paga — descoberta e inspeção (grátis) são livres.
3. **Respeito aos alvos**: rate limiting educado, sem burlar autenticação/paywall, sem
   coleta de dados pessoais além do publicamente disponível e necessário à sub-questão.
   Bloqueio explícito do site (403 persistente, robots) → registrar `inacessivel` e
   procurar a informação em outra fonte. Não contornar o bloqueio.
4. **Snapshot quando a fonte é volátil**: página que pode mudar/sumir e sustenta claim
   relevante → salvar cópia local (`projetos/<slug>/snapshots/`) com hash e data.
