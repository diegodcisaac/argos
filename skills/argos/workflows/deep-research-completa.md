# Workflow: Deep Research Completa

> A execução de referência do pipeline — todas as fases, todos os gates, validação
> integral. Use quando a decisão é importante, o tema é complexo e há orçamento para
> 30–80 execuções de agente. Para versões menores, ver
> `recon-rapido.md` e `atualizacao.md`.

## Pré-condições

- [ ] Pedido do usuário recebido (qualquer formato)
- [ ] Orçamento e prazo negociáveis com o usuário na Fase 0
- [ ] Orquestrador com acesso a todos os arquivos de `agentes/`, `protocolos/` e `templates/`

## Roteiro

### Fase 0 — Escopo *(~4 execuções · serial · fecha com humano)*

1. `agentes/fase-0-escopo/clarificador.md` → consulta a memória
   (`memoria/indice-de-pesquisas.md`) → Brief de Pesquisa + **proposta de tamanho
   (P/M/G)**
2. **Aprovação humana A1** (`protocolos/hitl.md`): brief + tamanho + perguntas, num
   pacote único. Pipeline parado até a resposta.
3. `agentes/fase-0-escopo/decompositor.md` → Árvore de Questões
4. **Gate G0** (checklist em `protocolos/gates-de-qualidade.md`, inclui A1 registrada)

### Fase 1 — Planejamento *(~3 execuções · serial · fecha com humano)*

5. **Sonda de capacidade** (`ferramentas/README.md`): busca nativa, Monid (saldo),
   egress/Scrapling, skills locais → anexa ao plano
6. `agentes/fase-1-planejamento/planejador.md` → Plano (matriz, orçamento, rodadas,
   orçamento de dados pagos)
7. `agentes/fase-1-planejamento/estrategista-de-fontes.md` → Mapa de Fontes
   (partindo de `memoria/territorios/` se existir)
8. **Gate G1 técnico** → **Aprovação humana A2**: pacote de 1 tela (o que será
   coletado onde, custos, riscos, o que NÃO será coberto). **Sem A2 registrada, a
   coleta não inicia.** Este é o último ponto de parada — depois daqui o pipeline
   roda autônomo até a entrega (salvo A3/A4).

### Fase 2 — Coleta *(~40% do orçamento · rodadas; paralela dentro da rodada)*

9. **Rodada 1 (amplitude)**: para cada sub-questão, spawnar os coletores designados na
   matriz — todos em paralelo, cada um só com suas entradas (`protocolos/handoffs.md`),
   usando as ferramentas confirmadas pela sonda (`ferramentas/README.md`):
   - `pesquisador-web.md` · `pesquisador-academico.md` · `pesquisador-de-dados.md` ·
     `pesquisador-do-contraditorio.md` · `cacador-de-primarias.md` ·
     `pesquisador-de-sinais-sociais.md` (janela de recência do brief)
10. Consolidar: deduplicar, computar taxa de novidade, rotear flags (encomendas);
    registrar custos de dados pagos no diário
11. **Rodadas 2+ (profundidade dirigida)**: só sub-questões abaixo do critério, queries
    refinadas pelos achados; repetir até 2 rodadas secas / cobertura / teto
    (`protocolos/criterios-de-parada.md`)
12. **Gate G2**

### Fase 3 — Triagem *(~15% · serial)*

13. `agentes/fase-3-triagem/auditor-de-fontes.md` → Registro de Fontes (ratings, grafo
    de dependência, vereditos)
14. Despachar encomendas de verificação (voltam ao Caçador de Primárias); re-auditar
15. `agentes/fase-3-triagem/extrator-de-evidencias.md` → Ledger de Evidências
16. **Gate G3** — queda de cobertura por descarte → mini-rodada F2 dirigida

### Fase 4 — Análise *(~15% · paralela por ramo, depois serial)*

17. 1 `sintetizador-tematico.md` POR RAMO da árvore, todos em paralelo (cada um só com
    o ledger do seu ramo)
18. `analista-de-hipoteses.md` para cada questão `disputada` (paralelo entre questões)
19. `detector-de-contradicoes.md` — o único com visão global; varre os 3 níveis
20. **Gate G4**

### Fase 5 — Validação *(~15% · 3 paralelos cegos + 1 consolidador)*

21. Em paralelo, SEM visibilidade mútua:
    - `verificador-de-fatos.md` (claims de sustentação crítica + únicos + amostra 10–20%)
    - `red-team.md` (6 linhas de ataque por conclusão central)
    - `critico-de-completude.md` (7 dimensões de ausência)
22. `calibrador-de-confianca.md` consolida → Relatório de Validação + parecer
23. **Gate G5**:
    - `retorno-fase-2`: despachar encomendas com a reserva de 20%; refluir por F3→F4→F5
      (incremental: só o material novo)
    - `retorno-fase-4`: re-análise dirigida
    - máx. 2 retornos; depois, lacunas → "O que não sabemos"

### Fase 6 — Síntese *(~5% · serial)*

23b. **Re-checagem dos status voláteis** (obrigatória): todo claim que pode ter mudado
    desde a coleta (projeto de lei, prazo, preço, cargo) é reaberto na origem. O que
    mudou é corrigido no ledger, e o relatório traz a data da checagem.
24. `redator.md` → Relatório Final (estrutura pela resposta; confiança calibrada
    literal; "O que não sabemos" completa)
25. `editor-revisor.md` → auditoria integral + amostral profunda; **Gate G6**
    (máx. 2 devoluções)
26. **Entrega**: relatório + apêndices (A–F do template)

### Fase 7 — Retrospectiva *(1 execução · obrigatória — fecha a pesquisa)*

27. `templates/retrospectiva.md` a partir do diário: números, o que funcionou/falhou,
    calibração das estimativas
28. Gravar memória: `memoria/indice-de-pesquisas.md` + `memoria/aprendizados.md` +
    `memoria/territorios/<tema>.md`
29. Propostas de mudança no sistema → ao humano (nunca auto-aplicadas)

## Pontos de atenção do Orquestrador

- **A regra de escrutínio proporcional** (final de `gates-de-qualidade.md`): resultado
  que coincide 100% com a posição prévia do usuário, conclusão contra consenso forte, ou
  decisão de alto custo → dobrar amostra do Verificador + segunda passada do Red Team.
- **Pontos humanos formais** (`protocolos/hitl.md`): A1 (brief+tamanho), A2 (plano —
  bloqueante), A3 (mudança de escopo), A4 (estouro ≥20%). Fora deles, autonomia total.
- **Diário sempre em dia** (`protocolos/memoria-e-aprendizados.md`): cada decisão,
  rodada, custo e beco — no ato; agentes entregam notas-de-diario em todo artefato.

## Variações de escala

| Orçamento | Ajuste |
|---|---|
| ~30 execuções | 1 coletor a menos por sub-questão P2/P3; amostra do Verificador 10%; Red Team só nas conclusões centrais |
| ~80 execuções | Rodadas extras de coleta; 2 Red Teams independentes com consolidação; verificação 100% dos claims citados no relatório |
| Acima disso | Considerar dividir a questão central em 2 pesquisas encadeadas — pipeline único gigante degrada a coerência da análise |
