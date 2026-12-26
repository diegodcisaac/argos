# Workflow: Atualização de Pesquisa

> Para quando já existe uma deep research entregue por este pipeline e o mundo mudou —
> ou o tempo passou o suficiente para desconfiar que mudou. 10–25 execuções. A vantagem
> estrutural: os artefatos antigos (árvore, ledger, registro de fontes, condições de
> invalidação) transformam a atualização num problema de DIFF, não de re-pesquisa.

## Pré-condições

- [ ] Artefatos da pesquisa original disponíveis (mínimo: relatório final com
  apêndices A–F; ideal: ledger e registro de fontes completos)
- [ ] Sem os artefatos, não há diff possível → rodar `deep-research-completa.md` ou
  `recon-rapido.md` do zero

## Roteiro

### 1. Triagem de validade *(1–2 execuções)*

O ponto de partida NÃO é re-coletar tudo — é reler o que a própria pesquisa disse que
a derrubaria:

- **Condições de invalidação** (tabela-mestra, apêndice A): para cada conclusão K-x,
  listar os eventos/evidências que a invalidariam. Elas são as queries da atualização.
- **Lacunas declaradas** ("O que não sabemos" + apêndice E): quais podem ter sido
  preenchidas pelo mundo desde então?
- **Contradições abertas** (apêndice D): surgiu o árbitro que faltava?
- **Perecibilidade**: classificar cada conclusão como `estavel` (fatos históricos,
  mecanismos) ou `perecivel` (números de mercado, cenário competitivo, regulação em
  tramitação, previsões com horizonte vencendo). Só as pereciveis + as com condição de
  invalidação plausível entram no escopo.

Saída: **Escopo do diff** — sub-questões reabertas (IDs originais, status
`reaberta-atualizacao`) + queries dirigidas.

### 2. Coleta dirigida *(3–8 execuções · paralela)*

Coletores conforme o tipo de cada sub-questão reaberta, com duas encomendas extras:

- **Re-verificação de fontes vivas**: URLs das fontes âncora ainda existem? Conteúdo
  mudou? Dados foram revisados pelo publicador? (fonte que sumiu vira flag no ledger)
- **Busca por invalidadores**: as queries derivadas das condições de invalidação,
  executadas literalmente — inclusive pelo `pesquisador-do-contraditorio.md` (o mundo
  pode ter produzido o ataque que o Red Team só imaginou)
- Recorte temporal das buscas: da data da pesquisa original até hoje

### 3. Triagem e diff do ledger *(2–3 execuções)*

`auditor-de-fontes.md` + `extrator-de-evidencias.md` sobre o material novo, com regras
de diff:

- Claims novos recebem IDs novos (a numeração continua da original — IDs nunca reciclam)
- Claim novo que atualiza um antigo: `substitui: E-xxx` (o antigo vira `superado`)
- Claim novo que CONTRADIZ um antigo em vigor: tensão de primeira prioridade
- Saída: **Diff do ledger** — adicionados / superados / contraditos / intactos

### 4. Re-análise seletiva *(2–4 execuções)*

`sintetizador-tematico.md` apenas nos ramos com diff não-vazio + `detector-de-
contradicoes.md` global (uma mudança num ramo pode tensionar conclusões de outro —
a varredura síntese×síntese roda inteira mesmo em atualização).

Para cada conclusão K-x original, veredicto de atualização:
`confirmada` (evidência nova corrobora) | `intacta` (nada novo a afetou) |
`ajustada` (número/recorte atualizado, direção mantida) | `enfraquecida` (confiança
cai) | `invalidada` (condição de invalidação disparou) | `nova` (conclusão que não
existia).

### 5. Validação do diff *(2–3 execuções)*

- `verificador-de-fatos.md`: claims novos que sustentam mudanças de veredicto
- `red-team.md`: APENAS conclusões `ajustadas`, `enfraquecidas` e `novas` (as
  `confirmadas`/`intactas` já sobreviveram uma vez; re-atacar tudo é re-pesquisa)
- `calibrador-de-confianca.md`: recalibra a tabela-mestra inteira (mesmo as intactas
  podem mudar de confiança na base — evidência envelhece) + novas condições de invalidação

### 6. Síntese incremental *(1–2 execuções)*

`redator.md` + `editor-revisor.md` produzem o **Adendo de Atualização** (não um
relatório novo):

- Sumário do diff: o que mudou, o que caiu, o que segue de pé — com datas
- Tabela: K-x | veredicto original (data) | veredicto atual | o que causou a mudança
- Novas condições de invalidação (para a próxima atualização)
- Nota metodológica: escopo do diff, o que NÃO foi re-verificado (as `estaveis`
  continuam com a validade da pesquisa original — dito explicitamente)

## Regra de degeneração

Se a triagem de validade (passo 1) reabrir **mais da metade das sub-questões P1**, a
atualização degenerou em re-pesquisa: pare, reporte ao usuário e proponha
`deep-research-completa.md` com o material antigo como insumo da Fase 0. Atualização
forçada sobre base podre entrega a pior combinação: custo de pesquisa nova com
confiança de pesquisa velha.

## Cadência sugerida

Ao entregar qualquer deep research, o Orquestrador propõe no rodapé do relatório uma
data de revisão baseada na perecibilidade média das conclusões (3 meses para temas de
mercado quente; 12+ para temas estruturais) — a atualização vira rotina, não socorro.
