# Registro de Fontes

> Produzido por: Auditor de Fontes (Fase 3), a partir dos achados da Fase 2. Vivo até o
> fim do pipeline. Regras em `protocolos/avaliacao-de-fontes.md`.

---
artefato: registro-de-fontes
agente: auditor-de-fontes
fase: 3 — rodada: 
data: 
insumos: achados F2 (rodadas [..]), mapa de fontes
status: 
---

## Tabela-mestra

| ID | Fonte (identificação completa) | Quem mediu (se diferente) | Link completo | Leitura | Tipo | Rating (letra) | Interesses | Veredicto | Ressalvas |
|---|---|---|---|---|---|---|---|---|---|
| S-001 | [veículo/emissor — título — autor — data — acesso em] | [originador] | [https://... ou `sem-link` + motivo] | página / PDF / PDF em parte / só resumo / só notícia | primária / acadêmica / institucional / jornalística / mercado / comunitária | A–F | [quem financia; lado declarado; "nenhum identificado"] | aprovada / aprovada-com-ressalva / descartada (motivo) | |

*(O rating numérico 1–6 é por ITEM de informação e vive no ledger, herdado claim a
claim. A letra é da fonte.)*

## Grafo de dependência (anti-circularidade)

| Cluster | Originador | Derivadas | Evidência da derivação |
|---|---|---|---|
| #1 | S-007 (release da empresa, 12/03) | S-041, S-058, S-102 | fraseado idêntico; cascata em 24h; mesmos números exatos |

> Para corroboração, cada cluster conta como UMA fonte.

## Descartes

| ID | Motivo do descarte | Claims afetados | Data |
|---|---|---|---|
| S-033 | rating E (fábrica de conteúdo); item central não localizável na origem | nenhum promovido | |

## Encomendas emitidas

| # | Tipo | Alvo | Para | Prioridade | Status |
|---|---|---|---|---|---|
| 1 | verificação de origem | número "X bi" citado em S-019 | cacador-de-primarias | alta | aberta |
