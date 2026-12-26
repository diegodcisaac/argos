# Máquina de Estados do Pipeline

> Referência formal para o Orquestrador Mestre. Define estados, transições, condições de
> gate e caminhos de retorno. Em caso de conflito com qualquer outro arquivo, este manda.

## Diagrama

```mermaid
stateDiagram-v2
    [*] --> F0_Escopo
    F0_Escopo --> G0
    G0 --> F0_Escopo : reprovado
    G0 --> F1_Planejamento : aprovado
    F1_Planejamento --> G1
    G1 --> F1_Planejamento : reprovado
    G1 --> F2_Coleta : aprovado
    F2_Coleta --> F2_Coleta : rodada n+1 (não saturou)
    F2_Coleta --> G2 : saturação ou teto
    G2 --> F2_Coleta : cobertura insuficiente
    G2 --> F3_Triagem : aprovado
    F3_Triagem --> G3
    G3 --> F2_Coleta : fontes reprovadas derrubaram sub-questão crítica
    G3 --> F4_Analise : aprovado
    F4_Analise --> G4
    G4 --> F4_Analise : sub-questão órfã
    G4 --> F5_Validacao : aprovado
    F5_Validacao --> G5
    G5 --> F4_Analise : conclusão refutada (re-análise)
    G5 --> F2_Coleta : lacuna crítica (falta evidência)
    G5 --> F6_Sintese : aprovado (ou 2 retornos esgotados)
    F6_Sintese --> G6
    G6 --> F6_Sintese : correções (máx. 2)
    G6 --> F7_Retrospectiva : entrega
    F7_Retrospectiva --> [*] : memória gravada
```

Nota HITL: G0 e G1 têm componente humano — além do checklist técnico, exigem
aprovação humana registrada (A1 no G0, A2 no G1 — `protocolos/hitl.md`). O pipeline
fica PARADO nesses gates até a resposta do humano; timeout não aprova.

**Exceção do roteiro rápido**: em `workflows/recon-rapido.md`, A1 e A2 acontecem juntas,
num único pacote que já traz o plano. Se a pessoa escolher outro tamanho, o pipeline volta
à Fase 1, refaz o plano e apresenta o A2 em separado.

## Estados

| Estado | Agentes ativos | Paralelismo | Artefatos produzidos |
|---|---|---|---|
| F0_Escopo | Clarificador → Decompositor | serial | Brief, Árvore de Questões |
| F1_Planejamento | Planejador → Estrategista de Fontes | serial | Plano, mapa de fontes |
| F2_Coleta | 2–5 pesquisadores por sub-questão | total | Achados brutos, Registro de Fontes (parcial) |
| F3_Triagem | Auditor → Extrator | serial | Registro de Fontes (com ratings), Ledger de Evidências |
| F4_Analise | Sintetizadores ∥ → Analista ACH → Detector de Contradições | parcial | Sínteses por ramo, Matriz ACH, Log de Contradições |
| F5_Validacao | Verificador ∥ Red Team ∥ Crítico → Calibrador | parcial | Relatório de Validação |
| F6_Sintese | Redator → Editor-Revisor | serial | Relatório Final |
| F7_Retrospectiva | Orquestrador | serial | Retrospectiva; memória gravada (índice, aprendizados, territórios) |

## Condições de transição (resumo executável)

Os checklists completos estão em `protocolos/gates-de-qualidade.md`. Aqui, a condição
mínima de cada transição:

- **G0 → F1**: brief assinado (escopo, questão central falsificável, janela de
  recência, critérios de sucesso, orçamento, tamanho escolhido) + árvore com
  prioridades P1/P2/P3 + **aprovação humana A1 registrada**.
- **G1 → F2**: toda sub-questão P1 tem ≥2 modalidades de busca designadas e
  critério de suficiência definido; sonda de capacidade executada e ferramentas
  designadas; orçamento de dados pagos definido + **aprovação humana A2 registrada
  no plano** (sem ela, F2 não inicia — sem exceção).
- **Loop interno F2**: `rodadas_secas < 2 AND orcamento_coleta_restante > 0 AND
  cobertura < alvo` → nova rodada. Senão → G2.
- **G2 → F3**: toda sub-questão P1 com cobertura ≥ alvo OU lacuna justificada no diário.
- **G3 → F4**: 100% das fontes com rating Admiralty; 100% dos claims no ledger com
  fonte vinculada; claims de fontes F6/E5+ descartados.
- **G4 → F5**: toda sub-questão tem síntese com resposta OU declaração de lacuna;
  contradições abertas registradas; ACH rodado onde havia hipóteses rivais.
- **G5 → F6**: nenhuma conclusão central com veredicto REFUTADA pendente; lacunas
  críticas tratadas (re-coleta) ou declaradas; confiança calibrada em 100% das conclusões.
- **G6 → F7**: checklist do Editor-Revisor 100% verde (rastreabilidade, linguagem
  de confiança, seção de lacunas, apêndices completos). Entrega ao usuário ocorre aqui.
- **F7 → fim**: retrospectiva preenchida com evidência do diário; memória gravada
  (índice + aprendizados + territórios); propostas de mudança de sistema encaminhadas
  ao humano. Sem F7, a pesquisa consta como `entregue-sem-retrospectiva` (pendência).

## Contadores e tetos

| Contador | Teto | Ao estourar |
|---|---|---|
| `rodadas_secas` (F2) | 2 | Fecha coleta → G2 |
| `retornos_G5` | 2 | Lacunas restantes viram "O que não sabemos" |
| `ciclos_G6` | 2 | Entrega com ressalvas do Editor anexadas |
| `orcamento_total` | definido no brief | Corta ramos P3, depois P2; registra corte no diário |

## Invariantes (verdadeiros em qualquer estado)

1. Nenhum artefato circula fora do formato do seu template.
2. Nenhum agente de coleta recebe conclusões ou hipóteses preferidas.
3. Todo descarte (fonte, claim, ramo da árvore) tem registro com motivo — nada some.
4. IDs nunca são reciclados: fonte descartada mantém seu S-xxx com status `descartada`.
5. O diário registra toda decisão — de gate, de rota, de custo — no momento em que
   ocorre; todo agente entrega notas de diário com seu artefato.
6. Aprovação humana nunca é emitida, inferida ou assumida por agente; pipeline parado
   em A1/A2 permanece parado até resposta humana.
7. Nenhuma execução paga (Monid e similares) fora do orçamento de dados aprovado.
