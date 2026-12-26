# Log de Contradições

> Produzido por: Detector de Contradições (Fase 4), com entradas iniciais do Extrator e
> dos Sintetizadores. Regras em `protocolos/resolucao-de-contradicoes.md`.

---
artefato: log-de-contradicoes
agente: detector-de-contradicoes
fase: 4 — rodada: 
data: 
insumos: sinteses de ramo, ledger, matrizes ACH, registro de fontes
status: 
---

## Contradições

### C-01

- **Nível**: claim×claim | síntese×síntese | síntese×ledger
- **Partes**: E-014 (B2, corroborado) × E-052 (A2, isolado) — ou Q-2 (síntese) × Q-5 (síntese)
- **Enunciado do conflito**: [as duas afirmações, verbatim, lado a lado]
- **Diagnóstico**: real | definicional | de-recorte | de-versao | de-atribuicao
  — [fundamento do diagnóstico]
- **Tentativa de resolução** *(se real)*: degrau [1–4] — [análise: por que o degrau
  favorece claramente um lado / por que empatou]
- **Desfecho**: resolvida (vencedor: E-xxx; perdedor rebaixado) | aberta-relevante |
  aberta-marginal | requer-recoleta (encomenda #[n]) | suspensa
- **Conclusões afetadas + teto imposto**: [conclusão de Q-x → teto `provável`] | nenhuma

### C-02

*(repetir)*

## Mapa de consistência (resumo)

| Métrica | Valor |
|---|---|
| Tensões detectadas (total) | |
| Por nível (claim/síntese/ledger) | |
| Artefatos (definicional/recorte/versão/atribuição) | |
| Reais resolvidas | |
| Abertas relevantes → Fase 5 + relatório | |
| Abertas marginais → apêndice | |
| Encomendas de re-coleta | |

## Tetos de força comunicados ao Calibrador

| Conclusão | Teto | Origem |
|---|---|---|
| [resposta de Q-2.1] | provável | C-01 aberta-relevante |

## Cobertura da varredura (declaração obrigatória)

- claim×claim: [fila do Extrator 100% + varredura cruzada entre ramos: sim/não]
- síntese×síntese: [pares de ramos comparados: todos/quais]
- síntese×ledger: [conclusões estabelecida/provavel auditadas contra o recorte: n de n]
