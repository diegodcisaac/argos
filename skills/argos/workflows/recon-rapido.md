# Workflow: Recon Rápido

> Versão compacta do pipeline — 8–15 execuções. Para quando se
> precisa de um panorama CONFIÁVEL rápido: menos profundidade, mas os mesmos princípios
> (rastreabilidade, contraditório, confiança calibrada). Um recon nunca finge ser uma
> deep research: o relatório declara o modo logo abaixo do título.

## O que se corta — e o que NUNCA se corta

| Corta | Mantém (inegociável) |
|---|---|
| Rodadas múltiplas (1 rodada única) | Ledger com IDs e proveniência |
| ACH formal | Ramo do contraditório na coleta |
| 3 validadores separados | 1 passada adversarial consolidada |
| Relatório longo | Linguagem de confiança calibrada |
| Árvore profunda (1 nível só) e reserva de 20% para re-coleta | Critério de suficiência por sub-questão |
| Auditoria amostral do Editor | Seção "O que não sabemos" |
| Retrospectiva longa (versão de 10 linhas) | **Aprovação humana A1+A2** (num único pacote combinado) |
| — | Diário de raciocínio + gravação em memória |

## Roteiro

### 1. Escopo relâmpago *(1 execução · fecha com humano)*

`agentes/fase-0-escopo/clarificador.md` em modo compacto (consulte `decompositor.md` e a
pasta `agentes/fase-1-planejamento/` só se travar; não abra os checklists completos): consulta à memória + brief reduzido (questão
central falsificável + escopo + **janela de recência** + posição prévia + orçamento) E
árvore rasa (3–5 sub-questões, 1 nível, que valem no lugar dos 3–7 ramos, com o ramo do contraditório) E plano de 1
página (modalidades + ferramentas da sonda + dados pagos, se houver) no mesmo passo.

**Aprovação humana combinada A1+A2** (`protocolos/hitl.md`): um único pacote — brief,
tamanho confirmado (P), plano e custos. Sem ela, a coleta não inicia — recon é rápido,
não é sem dono. Gate G0 reduzido: falsificabilidade + contraditório presente +
prioridades + aprovação registrada.

### 2. Coleta em uma rodada *(3–5 execuções · paralela)*

- `pesquisador-web.md` + UM especialista conforme o tipo da questão
  (`pesquisador-academico.md` OU `pesquisador-de-dados.md` OU `cacador-de-primarias.md`
  OU `pesquisador-de-sinais-sociais.md` quando a questão é sobre o agora)
- `pesquisador-do-contraditorio.md` — SEMPRE (o recon sem contraditório vira
  compilado de senso comum, que é exatamente o que o usuário não pediu)
- Cada coletor recebe um teto de chamadas (referência: 25 buscas e leituras) e os campos
  comuns de `protocolos/handoffs.md`
- Regras de coleta integrais: trecho literal, proveniência, buscas secas, flags

### 3. Triagem expressa *(1–2 execuções)*

`auditor-de-fontes.md` + `extrator-de-evidencias.md` (podem ser 1 execução combinada
em recon): ratings, teste de independência nos claims que vão sustentar as respostas,
ledger enxuto. O Mapa de Fontes é a lista curta do plano. Fonte E/F e item 5–6 continuam não entrando — pressa não rebaixa o piso.

### 4. Análise direta *(1–2 execuções)*

`sintetizador-tematico.md` sobre a árvore inteira (recon não paraleliza ramos):
respostas com cadeia claim-a-claim, forças declaradas, tensões diagnosticadas pela
escada. Grave em `sintese.md`. Sem ACH — questões `disputadas` ficam `disputadas`, com os dois lados expostos.

### 5. Validação consolidada *(1 execução)*

Um único validador executa, nesta ordem, as versões mínimas dos três mandatos:
- Verificação: reabrir as fontes dos claims que sustentam CADA resposta principal
  (os cinco elos de `verificador-de-fatos.md`)
- Red Team: as 2 linhas de ataque mais prováveis por conclusão (evidência + inferência)
  + pré-mortem da conclusão central
- Completude: varredura das dimensões 1, 3 e 5 (cobertura, vozes ausentes, premissas)
Com um validador só, não há cegueira entre validadores: ele só não pode ser quem escreveu a
síntese. Grave um veredito por claim (confirmado, corrigido, não conferido) e ignore o que os
papéis pedem sobre ACH.

Dois passos do Orquestrador antes da redação:
- **Conferência dirigida**: se faltou abrir um documento com boa chance de derrubar a resposta
  central, abra-o agora (até 10 chamadas). Não é nova rodada de coleta.
- **Correções no ledger**: leve cada correção ao claim, como manda
  `protocolos/rastreabilidade-e-citacao.md`. O redator trabalha com um ledger já corrigido.

Depois calibra: confiança final + condições de invalidação (regras integrais de
`niveis-de-confianca.md` — a escala não tem versão rápida).

### 6. Síntese *(1 execução)*

`redator.md` em formato curto (no apêndice, este passo vale no lugar do que o papel pede): resposta central com confiança na primeira frase,
achados citados [E-xxx], "O que não sabemos" obrigatória, apêndice mínimo (fontes com
link completo + claims citados). Antes de redigir, reabrir na origem o que pode ter
mudado desde a coleta. Auto-checagem do redator no lugar do Editor: zero afirmações órfãs,
termos da escala conferidos.

**Logo abaixo do título, obrigatório:**
> *Pesquisa rápida: uma rodada de busca e uma conferência independente. Não tem a
> profundidade de uma pesquisa completa.*

### 7. Retrospectiva curta *(no fechamento — obrigatória)*

10 linhas, não 10 páginas: números básicos (execuções, custos, taxa de aproveitamento),
1–3 aprendizados com evidência, linha no `memoria/indice-de-pesquisas.md`, atualização
de `memoria/territorios/` se rendeu. Pesquisa sem retrospectiva não está entregue.

## Quando escalar para a completa

Sinais, durante o recon, de que a questão merece o pipeline inteiro (reportar ao
usuário com custo estimado, aproveitando o já coletado como rodada 1):

- Contradições reais entre fontes de boa qualidade (a escada empata cedo demais)
- A resposta depende de hipóteses rivais estruturadas (pede ACH)
- O contraditório qualificado é forte (a "resposta esperada" está em risco real)
- Decisão associada de alto custo/irreversível apareceu no escopo
