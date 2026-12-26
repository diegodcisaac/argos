# Ledger de Evidências

> Produzido por: Extrator (Fase 3). A moeda única do pipeline: análise, validação e
> relatório citam claims daqui, por ID. Regras em `protocolos/rastreabilidade-e-citacao.md`.

---
artefato: ledger-de-evidencias
agente: extrator-de-evidencias
fase: 3 — rodada: 
data: 
insumos: achados aprovados F2, registro-de-fontes
status: 
---

## Claims

### E-001

- **Claim**: [afirmação atômica e autocontida: sujeito, valor/fato, recorte, período]
- **Classe**: fato | numero | opiniao-atribuida | previsao-atribuida | limite-metodologico
- **Fonte**: S-xxx — **Rating do item**: [letra+número, ex. B2]
- **Localização na fonte**: [p./seção/minuto] — **Link**: [https://...]
- **Pedigree** *(se numero)*: definição="..." | período=[..] | metodologia=[..]
- **Sub-questões**: Q-1.1, Q-2.3
- **Corroboração**: corroborado-por: E-xxx (S-yyy, cluster distinto) → `independencia: confirmada`
  | mesma-origem: S-zzz | isolado
- **Tensões**: tensiona: E-xxx (diagnóstico: real | definicional — [nota]) | nenhuma
- **Ressalvas herdadas**: [do veredicto do Auditor] | nenhuma
- **Status**: ativo | rebaixado (vencido-em: C-xx) | corrigido (substitui: E-yyy) | removido (veredicto: [..])

### E-002

*(repetir)*

## Índice por sub-questão (cobertura)

| Sub-questão | Claims | Fortes (≥B2 + independência) | Direção predominante | Cobertura vs. critério |
|---|---|---|---|---|
| Q-1.1 | E-001, E-014, E-031 | 2 | convergente | atingido |
| Q-1.2 | E-007 | 0 | — | abaixo (isolado, C3) |

## Fila de tensões reais (para o Detector de Contradições)

| Par | Enunciado do conflito | Triagem do Extrator |
|---|---|---|
| E-014 × E-052 | [valores incompatíveis para a mesma grandeza] | real — mesmo recorte e definição |
