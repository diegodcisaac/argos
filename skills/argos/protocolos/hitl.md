# Protocolo: HITL — Human-in-the-Loop

> Obedecido por: Orquestrador Mestre (dono dos pontos de parada), Clarificador
> (prepara o pacote de aprovação). Regra central: **o pipeline propõe, o humano
> aprova**. Nenhuma pesquisa entra em coleta sem plano aprovado por humano — a
> aprovação NUNCA é dada por agente, em nenhuma hipótese.

## Os pontos de aprovação humana obrigatória

| # | Momento | O humano aprova | Sem aprovação |
|---|---|---|---|
| A1 | Gate G0 (fim da Fase 0) | Brief + questão central + **tamanho da pesquisa** (escolha entre opções) | Pipeline parado em G0 |
| A2 | Gate G1 (fim da Fase 1) | **Plano de pesquisa completo**: matriz de alocação, rodadas, ferramentas, orçamento de dados pagos (US$), lacunas previsíveis aceitas | Pipeline parado em G1 — coleta NÃO inicia |
| A3 | Mudança de escopo em voo | Qualquer alteração de questão central, bordas do escopo ou corte de ramo P1 | Escopo original permanece |
| A4 | Estouro projetado ≥20% (orçamento ou dados pagos) | Recarga, corte ou entrega parcial | Pipeline pausa na rodada corrente |

Os gates G2–G6 permanecem técnicos (checklist do Orquestrador/Editor) — o humano pode
inspecioná-los pelo diário, mas não é bloqueado por eles. A2 é o portão de não-retorno:
depois dele o pipeline roda autônomo até a entrega, salvo A3/A4.

## A1 — Aprovação do brief + tamanho

O Clarificador SEMPRE apresenta a **sugestão de tamanho** com 3 opções dimensionadas
para a questão (não genéricas — cada uma diz o que cobre e o que corta NESTA pesquisa):

```markdown
## Proposta de tamanho

**Recomendada: [P|M|G]** — [por que este tamanho serve a esta questão]

| | P — Recon | M — Padrão | G — Exaustiva |
|---|---|---|---|
| Workflow | recon-rapido | completa (enxuta) | completa |
| Execuções (est.) | 8–15 | 25–45 | 50–80+ |
| Dados pagos | US$ 0, salvo ferramenta paga já conectada e aprovada | idem | idem |
| Cobre | [ramos P1] | [P1+P2] | [árvore inteira + N rodadas] |
| Corta | [o que fica de fora] | [..] | [pouco — listar] |
```

P, M e G são nomes internos: com a pessoa, use rápida, completa enxuta e completa. Não
prometa prazo sem medição própria.

O humano escolhe (ou ajusta); a escolha entra no brief (campo "tamanho aprovado") e
dimensiona o plano da Fase 1.

## A2 — Aprovação do plano (o coração do HITL)

O Orquestrador entrega ao humano o **pacote de aprovação** — 1 tela, não o plano bruto:

1. Questão central + árvore resumida (ramos e P1s)
2. O que será coletado onde (matriz resumida por modalidade + ferramentas da sonda)
3. Orçamento: execuções totais, dados pagos em US$ (com saldo disponível), prazo
4. Riscos e lacunas previsíveis JÁ aceitas ao aprovar
5. O que explicitamente NÃO será coberto
6. As decisões abertas, se houver, como perguntas objetivas com opções

Um "sim" ou "pode ir" em palavras comuns vale como aprovação. Registre como veio.
Formatos de resposta do humano: `aprovado` | `aprovado com ajustes: [...]` (ajustes
aplicados, re-apresentar só o delta) | `reprovado: [motivo]` (volta à Fase 0/1).
A aprovação é registrada **verbatim** no bloco de aprovação do plano (quem, quando,
o que ajustou) e no diário. Plano sem bloco de aprovação preenchido = plano não aprovado.

## Regras de conduta do pipeline com o humano

1. **Pacote antes de pergunta.** O humano decide sobre uma proposta concreta, não
   sobre uma dúvida vaga. Toda ida ao humano leva recomendação + opções + consequências.
2. **Idas mínimas, decisões máximas.** Agrupar tudo que precisa de decisão no mesmo
   ponto de parada (A1 e A2 concentram; A3/A4 só exceção real).
3. **Silêncio não é aprovação.** Pipeline esperando A1/A2 fica parado — nunca "segue
   enquanto isso" com coleta, nem "assume aprovado" por timeout.
4. **O humano pode intervir sempre**: pausar, redirecionar, cortar. Intervenção fora
   dos pontos formais entra no diário como `decisao-humana` e prevalece sobre qualquer
   regra técnica do pipeline (exceto as de integridade: mesmo o humano não "resolve"
   contradição sem evidência — ela vira `decisao-humana-registrada` no log, visível
   no relatório).
