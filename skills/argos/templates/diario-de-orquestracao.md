# Diário de Orquestração — decisoes.md

> Mantido por: Orquestrador Mestre, consolidando as `notas-de-diario` de cada agente.
> Vive em `projetos/<slug>/diario/decisoes.md`, ao lado dos arquivos por fase.
> Regra: escrito NO ATO — entrada retroativa é marcada como tal.

---
artefato: diario-de-orquestracao
pesquisa: [slug]
iniciado em: 
---

## Registro corrente

*(cronológico, mais recente no fim; toda entrada tem data/hora e fase)*

### [AAAA-MM-DD HH:MM] · F[n] · [tipo]

Tipos: `decisao` | `decisao-humana` | `gate` | `rodada` | `custo` | `beco` |
`surpresa` | `encomenda` | `nota` | `retroativa`

**Formato por tipo:**

- `decisao`: o que foi decidido · alternativa rejeitada · motivo (1–3 linhas)
- `decisao-humana`: pedido apresentado · resposta verbatim · o que mudou
- `gate`: G[n] · veredicto · itens vermelhos (se houver) · caminho tomado
- `rodada`: R[n] · execuções · claims novos · taxa de novidade · rodadas_secas=[n]
- `custo`: instrumento · endpoint/ação · custo unitário × N · acumulado da pesquisa
- `beco`: o que foi tentado · por que não rendeu · diagnóstico (para não repetir)
- `surpresa`: o achado/evento inesperado · impacto no rumo
- `encomenda`: o quê · para quem · motivo · status
- `nota`: a pequena coisa que pareceu valer registro

## Contadores vivos

| Contador | Valor atual |
|---|---|
| Execuções de agente (total / teto) | |
| Dados pagos (US$ gasto / aprovado) | |
| Rodadas de coleta · rodadas_secas | |
| retornos_G5 (de 2) · ciclos_G6 (de 2) | |

## Índice de decisões estruturais

*(atalho para as entradas `decisao`/`decisao-humana` que mudaram o desenho — nº da
entrada + meia linha; o leitor da auditoria começa por aqui)*

| # | Data | Decisão |
|---|---|---|
| | | |
