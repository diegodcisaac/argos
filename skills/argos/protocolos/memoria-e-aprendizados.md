# Protocolo: Memória, Aprendizados e Diário de Raciocínio

> Obedecido por: todos. Três camadas de registro, três propósitos: o **diário** documenta
> o raciocínio DENTRO de uma pesquisa; a **memória** carrega conhecimento ENTRE
> pesquisas; os **aprendizados** melhoram o sistema a cada execução. Nada se perde:
> tudo é markdown, guardado na pasta de trabalho da pessoa.

## Camada 1 — Diário de raciocínio (por pesquisa)

**Onde**: `projetos/<slug>/diario/` — um arquivo por fase (`fase-0-escopo.md`,
`fase-2-coleta.md`, ...) + `decisoes.md` central (template
`templates/diario-de-orquestracao.md`).

**Regra de ouro: se influenciou o rumo, está escrito.** O diário captura a linha de
raciocínio intermediária que normalmente evapora:

- **Decisões** — grandes e pequenas, com alternativa rejeitada e motivo em 1–3 linhas
  ("usei endpoint X e não Y porque preço/verificação"; "cortei a query Z: só eco")
- **Raciocínio intermediário** — por que uma rodada mirou onde mirou; a hipótese de
  busca que motivou uma query; a suspeita que mandou verificar uma fonte
- **Becos e surpresas** — buscas secas com diagnóstico, achados inesperados, fontes
  que se revelaram outra coisa
- **Custos e contadores** — cada `monid_run` (endpoint, custo), taxa de novidade por
  rodada, orçamento consumido por fase
- **Pequenas coisas** — o detalhe que pareceu irrelevante e foi anotado mesmo assim
  (metade das pistas da Fase 5 nasce aqui)

Quem escreve: **cada agente entrega, junto com seu artefato, suas notas de diário**
(seção `notas-de-diario` no rodapé do handoff); o Orquestrador consolida no arquivo da
fase no ato — nunca "depois". Escrever é parte do trabalho, não overhead: artefato sem
notas de diário é entrega incompleta (checagem de gate).

O diário é apêndice do relatório final (resumido) e fica íntegro na pasta da pesquisa
(auditoria completa).

## Camada 2 — Memória (entre pesquisas)

**Onde**: `memoria/` na pasta de trabalho da pessoa, nunca dentro da pasta da skill (modelos em
`templates/memoria.md`; se não existir, criar na retrospectiva da primeira pesquisa):

| Arquivo | Conteúdo | Quem escreve |
|---|---|---|
| `memoria/indice-de-pesquisas.md` | Uma linha por pesquisa: slug, questão, data, tamanho, status, conclusões-chave, data de revisão sugerida | Orquestrador (na entrega) |
| `memoria/aprendizados.md` | Aprendizados operacionais acumulados (ver Camada 3) | Retrospectiva |
| `memoria/territorios/<tema>.md` | Conhecimento reutilizável de território: fontes âncora que funcionaram (com rating confirmado), vocabulário que rendeu, armadilhas confirmadas, vozes/handles resolvidos | Retrospectiva (cria/atualiza) |

**Consulta obrigatória** (não opcional):

- **Fase 0**: Clarificador checa `indice-de-pesquisas.md` — já pesquisamos isso ou
  vizinho? Pesquisa anterior pode virar insumo, ou o pedido pode ser uma ATUALIZAÇÃO
  (workflow `atualizacao.md`) em vez de pesquisa nova. Reportar o que achou no brief.
- **Fase 1**: Estrategista de Fontes carrega `territorios/<tema>.md` se existir — o
  mapa de fontes começa do acumulado, não do zero. Registrar no plano: "memória de
  território consultada: sim/não/inexistente".
- **Workflow de atualização**: artefatos da pesquisa original são a entrada principal
  (já previsto lá).

**Higiene**: memória é conhecimento CONFIRMADO — fonte entra em `territorios/` com o
rating que recebeu e a data; na reutilização, o Auditor re-valida (fonte boa em 2025
pode ter perdido qualidade). Nada de opinião solta na memória.

## Camada 3 — Aprendizados (melhoria do sistema)

**Quando**: fase final obrigatória de TODO workflow (F7 — Retrospectiva), depois da
entrega. Template: `templates/retrospectiva.md`. O Orquestrador (ou um agente
dedicado) responde com evidência do diário:

1. **O que funcionou** — instrumentos, fontes, queries, decisões de desenho que
   renderam (com números: taxa de novidade, custo por claim útil)
2. **O que falhou ou custou caro** — ferramentas que quebraram, becos caros, gates
   que reprovaram e por quê, estimativas (tamanho/custo) vs. realizado
3. **O que muda no sistema** — proposta concreta: ajuste em arquivo de agente,
   protocolo, template ou ferramenta (ex.: "adicionar flag X ao coletor Y")
4. **O que vai para a memória** — entradas novas de `territorios/` e `aprendizados.md`

Destino: itens 1–2 viram entradas datadas em `memoria/aprendizados.md` (append-only,
mais recente no topo); item 3 vira mudança REAL nos arquivos da skill — proposta
no relatório da retrospectiva e aplicada com aprovação do humano (mudança de sistema é
decisão de dono, não de pipeline); item 4 é gravado direto.

`aprendizados.md` também aceita entradas **fora de pesquisa** (ex.: avaliação de
ferramenta nova, mudança de ambiente) — qualquer conhecimento operacional confirmado,
sempre datado e com contexto.

## Invariantes das três camadas

1. Markdown sempre; versionado sempre; datado sempre.
2. Append e correção marcada — nunca reescrita silenciosa de registro passado.
3. Aprendizado sem evidência (diário, custo, resultado) não entra — memória sem evidência
   é pior do que memória vazia.
4. A retrospectiva não é opcional nem "se der tempo": pesquisa sem retrospectiva não
   está entregue (checagem do workflow).
