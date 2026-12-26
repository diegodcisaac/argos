# Protocolo: Avaliação de Fontes

> Obedecido por: Auditor de Fontes (aplicação formal), todos os coletores (triagem de
> campo), Verificador de Fatos (re-checagem). Referenciado pelos gates G2 e G3.

## O sistema de rating (código Admiralty adaptado)

Toda fonte recebe um rating de **dois eixos independentes**: a confiabilidade do EMISSOR
(letra) e a credibilidade da INFORMAÇÃO específica (número). Os eixos não se contaminam:
uma agência excelente publica um item não-corroborado (A3); um blog obscuro publica um
documento primário autêntico (E1).

### Eixo 1 — Confiabilidade da fonte (A–F)

| Rating | Nome | Critério |
|---|---|---|
| **A** | Confiável | Histórico consistente de precisão no domínio; processo editorial/metodológico verificável; independência do resultado |
| **B** | Usualmente confiável | Bom histórico com deslizes menores; processo existente mas menos rigoroso |
| **C** | Razoavelmente confiável | Histórico misto; competência no tema mas processo fraco, OU processo bom mas fora de sua especialidade |
| **D** | Nem sempre confiável | Histórico de imprecisões; interesse direto no tema; processo opaco |
| **E** | Não confiável | Histórico de distorção/fabricação; propaganda; fábrica de conteúdo |
| **F** | Não avaliável | Sem histórico verificável (fonte nova, anônima, único post) |

Sinais que SOBEM a letra: emite correções e erratas; método publicado; separação clara
entre reportagem e opinião; especialização no domínio; previsões passadas conferíveis.
Sinais que DESCEM: financiamento pelo interessado no resultado; histórico de números
sem fonte; manchete sistematicamente além do texto; anonimato sem justificativa.

### Eixo 2 — Credibilidade da informação (1–6)

| Rating | Nome | Critério |
|---|---|---|
| **1** | Confirmada | Corroborada por fonte INDEPENDENTE (originador distinto) de boa qualidade |
| **2** | Provavelmente verdadeira | Coerente com o corpo estabelecido; fonte em posição de saber; sem corroboração independente ainda |
| **3** | Possivelmente verdadeira | Plausível; parcialmente coerente; posição de saber incerta |
| **4** | Duvidosa | Tensiona o corpo estabelecido sem explicação; fonte fora da posição de saber |
| **5** | Improvável | Contradiz evidência sólida; mecanismo implausível |
| **6** | Não avaliável | Sem elementos para julgar |

### Regras de uso do rating

1. **Rating por item, não por lote.** Uma fonte com 5 informações relevantes recebe 1
   letra e até 5 números.
2. **Pisos de uso**: claims que sustentam conclusões `estabelecida` exigem cadeia com
   pelo menos um item A1/A2/B1 **e** corroboração independente. Itens 5 e 6, e fontes
   E/F, não geram claims — geram no máximo pistas de coleta.
3. **Rebaixamento por flag**: `origem-nao-localizada` → número máximo 3;
   `autenticidade-nao-confirmada` → máximo 4; `fonte-interessada` sem corroboração →
   máximo 3.
4. **O rating acompanha o claim** por herança no ledger e aparece na cadeia de
   qualquer conclusão.

## O teste de independência (anti-circularidade)

Duas fontes só corroboram uma à outra se seus **originadores** são distintos. Antes de
marcar confirmação (número 1), o Auditor executa:

1. **Trilha de citação**: cada versão cita quem? Siga links e menções até o primeiro
   publicador de cada uma.
2. **Teste do fraseado**: frases idênticas ou quase idênticas em "fontes diferentes" =
   forte indício de release/eco único.
3. **Teste cronológico**: quem publicou primeiro? Publicações em cascata nas mesmas
   48h apontam origem única.
4. **Teste do dado**: os mesmos números EXATOS (mesmo arredondamento peculiar) em
   fontes "independentes" apontam planilha única.

Resultado registrado no grafo de dependência: `S-041 deriva-de S-007`. Para
corroboração, o cluster inteiro conta como UM.

## Quem mediu, não quem publicou

Vale para todo número ou estudo: registre no achado **quem mediu** (originador) separado
de **quem publicou** (veículo). Três erros a barrar já na coleta:

- **Atribuição trocada**: o número da empresa A aparece no relatório da empresa B.
- **Fusão de originadores vizinhos**: a matéria cita o estudo de um terceiro, e o número
  vira "da matéria", às vezes mudando de lugar ou de população.
- **Fusão de trecho de busca**: o resumo do buscador junta duas fontes. Número que só
  existe em resumo de busca tem credibilidade máxima 3 até a página ser aberta.

## Triagem de campo (para coletores, versão 60 segundos)

Antes de gastar tempo com uma fonte desconhecida, o coletor aplica quatro movimentos —
a lógica é sair da página e olhar o que o resto do mundo diz dela:

1. **Pare** — você reconhece esta fonte? Sabe quem publica?
2. **Investigue o emissor** — busque a fonte FORA dela mesma (quem financia? histórico?)
3. **Ache cobertura melhor** — a mesma informação existe em fonte que você já confia?
4. **Rastreie a origem** — a página cita origem? A origem diz aquilo mesmo?

Reprovou e o item é relevante? Colete com flag; o Auditor decide. Não descarte em
silêncio no campo.

## Casos recorrentes

| Caso | Tratamento |
|---|---|
| Wikipedia / agregadores enciclopédicos | Nunca é fonte final; é ÍNDICE de fontes — siga as referências |
| Release corporativo / assessoria | D pelo interesse; itens factuais autodeclarados (datas, lançamentos) podem ser 2; números de mercado, máximo 3 sem corroboração |
| Relatório de consultoria com método opaco | C/D; usar para ordem de grandeza com ressalva explícita |
| Post de especialista identificável | Letra pelo histórico DELE no tema; sem processo editorial, número máximo 2 |
| Conteúdo gerado por IA sem autoria | F até prova de curadoria humana verificável |
| Documento vazado | Autenticidade primeiro (metadados, confirmações independentes); sem ela, máximo 4 |
| Tradução | Rating da fonte original; erros de tradução são risco adicional — em claim crítico, conferir o original |
