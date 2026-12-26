# Protocolo: Critérios de Parada e Saturação

> Obedecido por: Orquestrador (loops de fase), coletores da Fase 2 (parada local),
> Planejador (definição dos critérios por sub-questão). Pesquisa sem critério de parada
> não termina — ela é abandonada. Este protocolo garante que o fim seja uma decisão,
> não um esgotamento.

## Os três níveis de parada

### 1. Parada local (o coletor, dentro de uma sub-questão)

O coletor encerra sua sub-questão quando QUALQUER um destes ocorre:

- **Critério de suficiência atingido** (definido na árvore; ex.: "2 fontes
  independentes A/B convergem" ou "primária oficial localizada")
- **Saturação de busca**: 3 buscas consecutivas bem variadas (vocabulário, operadores,
  camadas diferentes) só retornam material já coletado
- **Beco documentado**: as pistas restantes têm custo desproporcional ao valor
  (registrar `pista-nao-perseguida` + custo estimado — o Orquestrador pode reativar)

Status de entrega: `suficiente` | `parcial` | `seco` — sempre declarado.

### 2. Parada de rodada (o Orquestrador, na Fase 2)

Ao fim de cada rodada, o Orquestrador computa:

- **Taxa de novidade da rodada**: claims novos relevantes ÷ execuções de coleta da
  rodada. Rodada com taxa ~zero = **rodada seca**.
- `rodadas_secas ≥ 2` consecutivas → fecha a coleta (ir ao G2)
- `cobertura ≥ alvo` em todas as P1 → fecha a coleta
- `orcamento_coleta` esgotado (lembrando a reserva de 20% para re-coleta) → fecha com
  registro do que ficou aberto

A regra das 2 rodadas secas existe porque 1 rodada seca pode ser azar de queries; 2
consecutivas, com vocabulário variado, é sinal real de esgotamento do acessível.

### 3. Parada de pipeline (o Orquestrador, nos retornos do G5)

- `retornos_G5 ≤ 2`. No terceiro parecer de retorno, o pipeline NÃO volta: as lacunas
  e refutações remanescentes são movidas explicitamente para "O que não sabemos" /
  removidas das conclusões, com registro no diário.
- Racional: retornos além de 2 indicam que a evidência acessível não sustenta mais do
  que o pipeline já extraiu. Insistir não produz conhecimento — produz atraso e
  overfitting ao material existente.

## Suficiência ≠ exaustão

O padrão de parada é **suficiência para o critério**, nunca "não há mais nada a achar".
Sinais de que se está perseguindo exaustão (e queimando orçamento):

- Rodadas retornando variações do mesmo cluster de origem (eco, não novidade)
- Novos achados só mudam a 3ª casa decimal da mesma resposta
- Coleta profunda em ramos P3 enquanto P1 tem lacuna
- "Só mais uma rodada" pela 3ª vez sem mudança de query strategy

## Orçamento como instrumento de qualidade

O orçamento (execuções de agente / tempo) definido no brief é distribuído pelo
Orquestrador (~10% escopo+plano, ~40% coleta, ~15% triagem, ~15% análise, ~15%
validação, ~5% síntese) e monitorado no diário. Regras de aperto:

1. Cortar profundidade antes de cortar fase: reduzir rodadas e ramos P3/P2 — **nunca
   pular triagem ou validação** (pesquisa grande mal validada vale menos que pesquisa
   menor validada).
2. Todo corte é registrado no diário E herdado pelo relatório ("por restrição de
   orçamento, [ramo] foi coberto até [nível]").
3. Estouro projetado ≥20% → o Orquestrador para e reporta ao usuário com opções
   (cortar escopo / aumentar orçamento / entregar parcial declarado) — essa é uma das
   raras razões legítimas para interromper o pipeline e perguntar.

## Registro da parada

Toda parada (local, rodada, pipeline) gera uma linha no diário: o quê, quando, por
qual critério, o que ficou aberto. O apêndice metodológico do relatório resume: quantas
rodadas, taxa de novidade final, o que fechou por suficiência vs. orçamento — o leitor
sabe exatamente o quão "esgotada" a pesquisa está.
