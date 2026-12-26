# Protocolo: Gates de Qualidade

> Executado por: Orquestrador Mestre (G0–G5) e Editor-Revisor (G6). Um gate é um
> checklist binário: TODO item verde = aprovado; qualquer item vermelho = reprovado com
> caminho de retorno definido. Não existe "aprovado com pendência" — pendência ou vira
> item resolvido, ou vira decisão registrada no diário com justificativa.

## G0 — Escopo fechado (após Fase 0)

- [ ] Memória consultada (`memoria/indice-de-pesquisas.md`) e resultado no brief
- [ ] Questão central passa nos 3 testes: falsificável, granular, causa-vs-sintoma
- [ ] Escopo com bordas explícitas (dentro E fora; recortes geográfico/temporal/segmento)
- [ ] Janela de recência definida
- [ ] Critério de sucesso verificável por terceiros
- [ ] Posição prévia do usuário registrada (ou "nenhuma declarada")
- [ ] Proposta de tamanho (P/M/G + recomendação) apresentada ao humano
- [ ] **Aprovação humana A1 registrada no brief (verbatim)** — item bloqueante
- [ ] Orçamento e prazo definidos (coerentes com o tamanho aprovado); premissas assumidas listadas
- [ ] Árvore: 3–7 ramos; folhas atômicas; prioridades P1–P3 distribuídas (não uniforme)
- [ ] Toda folha tem critério de resposta suficiente
- [ ] Ramo do contraditório presente (ou ausência justificada)
- [ ] Teste MECE declarado no rodapé da árvore

**Reprovou** → volta ao Clarificador/Decompositor com os itens vermelhos.

## G1 — Plano executável (após Fase 1)

- [ ] 100% das folhas na matriz de alocação
- [ ] Toda P1 com ≥2 modalidades de coleta
- [ ] Sonda de capacidade executada; toda ferramenta designada foi confirmada pela sonda
- [ ] Memória de território consultada (`memoria/territorios/`) — resultado no plano
- [ ] Orçamento fecha, com reserva de ~20% para re-coleta
- [ ] Orçamento de dados pagos definido (≤ saldo da sonda) com fatias por coletor
- [ ] Toda P1 com plano B para evidência inexistente
- [ ] Esquema de rodadas com teto explícito
- [ ] Mapa de fontes: âncoras por ramo, campo de interesses, armadilhas, vocabulário
      das visões em disputa
- [ ] Zero hipóteses de resposta no plano (coletores vão lê-lo)
- [ ] **Aprovação humana A2 registrada no plano (verbatim)** — item bloqueante:
      sem ele a Fase 2 não inicia, ainda que todo o resto esteja verde

**Reprovou** → volta ao Planejador/Estrategista com os itens vermelhos.

## G2 — Coleta saturada (fim das rodadas da Fase 2)

- [ ] Toda sub-questão P1 atingiu seu critério de suficiência OU tem lacuna justificada
      no diário
- [ ] Condição de fechamento legítima: 2 rodadas secas OU teto de orçamento OU
      cobertura ≥ alvo (qual delas, registrado)
- [ ] Buscas secas registradas (a ausência documentada é parte da coleta)
- [ ] Flags pendentes dos coletores todas roteadas (encomendas emitidas)
- [ ] Nenhum coletor entregou interpretação no lugar de achado (amostragem do Orquestrador)

**Reprovou** → rodada dirigida adicional nas sub-questões descobertas (se orçamento
permite) OU lacuna declarada + registrada.

## G3 — Evidência limpa (após Fase 3)

- [ ] 100% das fontes com ID e rating Admiralty (por item relevante)
- [ ] Link completo em toda fonte (ou `sem-link` + motivo); quem mediu identificado
- [ ] Grafo de dependência montado; zero corroborações entre fontes do mesmo cluster
- [ ] Descartes com motivo; IDs preservados
- [ ] 100% dos claims atômicos, autocontidos, vinculados a fonte aprovada
- [ ] Tensões marcadas em par com triagem definicional feita
- [ ] Cobertura por sub-questão calculada — e nenhuma P1 caiu abaixo do critério por
      causa de descartes (senão: reabrir F2 para ela ANTES de seguir)

**Reprovou** → itens ao Auditor/Extrator; queda de cobertura → F2 dirigida.

## G4 — Análise fechada (após Fase 4)

- [ ] Toda sub-questão com resposta OU lacuna declarada (zero órfãs)
- [ ] Toda resposta cita claims por ID; inferências marcadas
- [ ] Força `estabelecida` só com independência confirmada
- [ ] Questões disputadas com matriz ACH (conjunto de hipóteses com a nula; diagnósticos
      marcados; sensibilidade nominada)
- [ ] Nenhuma tendência afirmada sem medição anterior à janela
- [ ] Varredura de contradições nos 3 níveis declarada (com ausência × existência); toda tensão com diagnóstico e
      destino; tetos de força comunicados
- [ ] Surpresas destacadas (achados contra a expectativa do brief)

**Reprovou** → volta ao agente da Fase 4 responsável pelo item.

## G5 — Sobreviveu à validação (após Fase 5) — o gate decisivo

- [ ] 100% dos claims de sustentação crítica verificados; nenhum `refutado`/
      `nao-confirmado` remanescente em cadeia ativa
- [ ] Red Team: 6 linhas de ataque por conclusão central; nenhuma `refutada` pendente;
      danos aplicados (rebaixamentos feitos)
- [ ] Crítico: 7 dimensões varridas; lacunas críticas com destino executado
      (re-coleta feita OU rebaixamento + declaração)
- [ ] Calibrador: confiança final em 100% das conclusões, com a conta; regra do elo
      mais fraco aplicada; condições de invalidação escritas
- [ ] Padrões de falha escalados pelo Verificador foram tratados (amostra ampliada)
- [ ] Contador `retornos_G5` ≤ 2 (no limite: lacunas restantes explicitamente movidas
      para "O que não sabemos", com registro)

**Reprovou** → conforme parecer do Calibrador: `retorno-fase-4` ou `retorno-fase-2`
(com encomendas). Cada retorno incrementa o contador.

## G6 — Publicável (após Fase 6; executor: Editor-Revisor)

- [ ] Status voláteis re-checados na origem depois do G5, com data
- [ ] Toda fonte citada abre pelo link do apêndice (ou está marcada `sem-link`)
- [ ] Zero afirmações factuais órfãs (sem E-xxx/inferência/atribuição)
- [ ] Auditoria amostral profunda: 10–15 citações abertas contra o ledger, ≤1 desvio
      (2+ → auditoria integral + devolução)
- [ ] Linguagem de confiança = tabela-mestra, conclusão a conclusão
- [ ] "O que não sabemos" povoada e conferida contra validação (contradições abertas,
      lacunas relevantes, condições de invalidação)
- [ ] Sumário executivo ≤1 página, sem conteúdo novo
- [ ] Apêndices completos (fontes citadas, ledger citado, contradições, metodologia)
- [ ] Números consistentes entre menções; termos estáveis entre seções

**Reprovou** → devolução ao Redator (máx. 2 ciclos; depois, desvios sobem ao
Orquestrador com parecer).

## F7 — Retrospectiva executada (após a entrega; fecha a pesquisa)

- [ ] `templates/retrospectiva.md` preenchida com evidência do diário (números, não opinião)
- [ ] `memoria/indice-de-pesquisas.md` — linha da pesquisa adicionada
- [ ] `memoria/aprendizados.md` — entradas datadas gravadas (ou "nenhum aprendizado novo" justificado)
- [ ] `memoria/territorios/<tema>.md` — criado/atualizado (ou n/a justificado)
- [ ] Propostas de mudança no sistema encaminhadas ao humano (nunca auto-aplicadas)
- [ ] Diário íntegro em `projetos/<slug>/diario/` (toda fase tem arquivo; decisoes.md completo)

**Pendente** → pesquisa consta como `entregue-sem-retrospectiva`; próxima Fase 0 de
qualquer pesquisa acusa a pendência.

## Regra de escrutínio proporcional

Os checklists acima são o piso. O Orquestrador **aumenta** o escrutínio quando o risco
sobe: conclusão que contraria forte consenso, decisão de alto custo irreversível, ou
resultado que coincide perfeitamente com a posição prévia do usuário (coincidência
completa demais é sinal de contaminação, não de sorte) → dobrar a amostra do
Verificador e encomendar segunda passada do Red Team com foco no ponto de risco.
