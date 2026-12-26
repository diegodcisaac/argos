# Protocolo: Resolução de Contradições

> Obedecido por: Sintetizadores (tensões do próprio ramo), Detector de Contradições
> (autoridade global), Extrator (triagem inicial). Regra de ferro do sistema:
> **contradição nunca morre em silêncio** — ou é resolvida com fundamento registrado,
> ou sobe ao relatório como incerteza declarada.

## Passo 0 — Diagnóstico: é contradição mesmo?

A maioria das "contradições" é artefato. Antes de qualquer resolução, diagnostique:

| Diagnóstico | Teste | Tratamento |
|---|---|---|
| `definicional` | As fontes definem o termo/métrica igual? (cheque o pedigree) | Não é contradição. Registrar a diferença de definição — e levá-la ao relatório se o leitor puder tropeçar nela |
| `de-recorte` | Mesmo período? Mesma geografia/população/segmento? | Não é contradição. As duas podem ser verdadeiras nos seus recortes |
| `de-versao` | Uma é revisão/atualização da outra? (dados revisados, norma alterada) | Não é contradição. A vigente prevalece; a antiga fica com status `superada` |
| `de-atribuicao` | Uma reporta fato, outra reporta OPINIÃO de alguém sobre o fato? | Não é contradição entre si. Classes diferentes de claim |
| `real` | Mesmas definições, mesmo recorte, mesma classe — afirmações incompatíveis | Seguir para a escada |

Artefatos encerram-se aqui, com o diagnóstico registrado. Diagnóstico registrado é
resultado valioso: "as fontes divergem porque medem coisas diferentes" evita que o
leitor (ou o próximo pesquisador) refaça a confusão.

## A escada de resolução (para contradições reais)

Aplicar os degraus NA ORDEM. Resolver exige um degrau **claramente** favorável a um
lado; empate no degrau → desça ao próximo; empate em todos → não resolve.

1. **Qualidade e independência das fontes.** Rating Admiralty das cadeias: A1
   corroborado independente vence C3 isolado. Atenção: cluster circular conta como um.
2. **Proximidade da medição.** Quem está mais perto do fato? Medição > estimativa;
   primária > relato; quem viu > quem ouviu. (Usa `protocolos/hierarquia-de-evidencia.md`.)
3. **Recência relevante.** O mais novo vence SE o fenômeno é mutável no tempo E a
   medição nova é comparável. Recência NÃO é trunfo para fatos históricos nem
   compensa método pior.
4. **Posição de conhecimento e incentivo.** Quem tinha acesso direto ao fato? Alguma
   das fontes afirma CONTRA o próprio interesse (peso extra)? Alguma tem incentivo
   direto para a versão que sustenta (desconto)?

## Desfechos possíveis

| Desfecho | Quando | Consequências obrigatórias |
|---|---|---|
| `resolvida` | Um degrau decidiu | Registrar degrau + fundamento; claim perdedor rebaixado no ledger (status `vencido-em: C-xx`), NUNCA apagado |
| `aberta-relevante` | Empate e afeta conclusão | Vai ao Red Team como pauta; teto `provável` na conclusão afetada; entra em "O que não sabemos" com OS DOIS lados apresentados |
| `aberta-marginal` | Empate, sem impacto em conclusão | Registrada no log; apêndice |
| `requer-recoleta` | Existe evidência localizável que arbitraria (a primária, o dado oficial) | Encomenda ao Orquestrador com a busca específica; contradição fica `suspensa` até a resposta |

## Regras duras

1. **Proibido resolver por conveniência narrativa.** "Escolhi a versão que encaixa na
   história" não é degrau. Se você não consegue nomear o degrau, não resolveu.
2. **Proibido harmonizar.** Reescrever as duas posições até "caberem juntas" esconde a
   contradição em vez de tratá-la. As afirmações mantêm seus enunciados originais.
3. **Proibido apagar o perdedor.** Rebaixado, com trilha. Auditoria futura pode
   reabrir a disputa com evidência nova.
4. **Contradição com claim de sustentação crítica** (lista do ACH) tem prioridade
   máxima de tratamento e SEMPRE vai ao Verificador de Fatos, mesmo se "resolvida".
5. **Duas resoluções do mesmo par por agentes diferentes** (Sintetizador resolveu, 
   Detector discorda) → prevalece o Detector (visão global), com as duas análises no log.

## O que o relatório final herda

- Contradições `aberta-relevante`: apresentadas no corpo, com os dois lados, os
  ratings de cada cadeia e o motivo do empate. O leitor decide informado — essa é a
  forma honesta de entregar incerteza.
- Diagnósticos definicionais que afetam números centrais: nota metodológica na
  primeira menção do número.
- O log completo: apêndice, sempre.
