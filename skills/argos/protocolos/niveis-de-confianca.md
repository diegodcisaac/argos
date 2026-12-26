# Protocolo: Níveis de Confiança

> Obedecido por: TODOS os agentes que emitem juízo (Sintetizadores, Analista ACH,
> Calibrador, Redator, Editor). Os termos desta escala são RESERVADOS: usar um deles é
> afirmar a faixa de probabilidade correspondente.

## Por que uma escala padronizada

"Provavelmente", em linguagem natural, significa qualquer coisa entre 30% e 90%
dependendo de quem fala — e o leitor decide com base nessa palavra. Este protocolo
elimina a ambiguidade: cada termo mapeia para uma faixa fixa. Quem escreve escolhe o
termo pela faixa que realmente sustenta; quem lê recupera a faixa pelo termo.

## A escala

| Termo reservado | Faixa | Uso típico |
|---|---|---|
| **quase certo** | 93–99% | Cadeia A1 corroborada, múltiplas primárias convergentes, Red Team sem ataque viável |
| **muito provável** | 80–93% | Base forte e independente; ataques existem mas respondidos |
| **provável** | 55–80% | Evidência boa com ressalvas reais (dependências, lacuna relevante, contraditório não-trivial) |
| **incerto / dividido** | 45–55% | Evidência qualificada dos dois lados; ACH sem separação clara |
| **improvável** | 20–45% | Evidência majoritariamente contrária, com resíduo a favor |
| **muito improvável** | 7–20% | Base sólida contrária; sobra mecanismo especulativo |
| **quase impossível** | 1–7% | Contradiz evidência de alta qualidade convergente |

Regras da escala:

1. **Nunca 0%, nunca 100%.** Certeza absoluta não é um resultado de pesquisa.
2. **Termos fora da escala são proibidos em juízo**: "certamente", "obviamente",
   "sem dúvida", "impossível" não existem em texto de conclusão. "Possivelmente" e
   "talvez" só em rascunho — na entrega, cada juízo tem um termo da escala.
3. **Fato verificado não usa a escala.** "A lei foi publicada em 12/03 [E-041]" é
   afirmação factual citada, não juízo probabilístico. A escala é para conclusões,
   projeções e inferências.
4. **Números explícitos são bem-vindos** ("~70%") desde que acompanhados do termo
   ("provável") — o termo é o contrato, o número é o refinamento.

## Quando a busca não encontrou

Escreva "não encontramos", nunca "não existe", e diga onde procurou. Uma lacuna só conta
como **demonstrada** depois de pelo menos três buscas com palavras diferentes e da abertura
dos documentos mais prováveis de trazer o dado. Se algum ficou fechado, cite-o. Antes disso,
é falha de coleta, e o relatório diz isso.

## Como explicar a escala a quem lê

Frase pronta, para adaptar: *"Provável" quer dizer de 55% a 80% de chance de a frase estar
certa. "Incerto" quer dizer perto de meio a meio. "Base" diz se as provas são fracas (baixa),
razoáveis (média) ou fortes (alta).* Explique só os termos que o relatório usa.

## Confiança na evidência ≠ probabilidade do evento

São dois eixos que o texto não pode misturar:

- **Probabilidade do juízo** (a escala acima): quão provável é que a afirmação seja
  verdadeira / o evento ocorra.
- **Confiança na base** (baixa/média/alta): quão sólida é a evidência por trás do juízo.

"Provável, com confiança baixa na base" é legítimo (a evidência disponível aponta para
lá, mas é rala) e MUITO diferente de "provável com confiança alta". O Calibrador emite
os dois eixos; o Redator carrega os dois quando a confiança na base for baixa ou média
("provavelmente X, embora a base para esta estimativa seja limitada [lacuna L-03]").

## A regra do elo mais fraco

A confiança de uma conclusão ≤ confiança do elo mais fraco da sua cadeia **essencial**
(claims sem os quais a conclusão não se sustenta; claims meramente ilustrativos não
contam). Corolários:

- Cadeia com um único claim não corroborado independentemente → teto `provável`.
- Conclusão apoiada em inferência não testada → teto `provável`.
- Contradição aberta relevante incidente → teto `provável` (imposto pelo Detector).
- Cadeias de inferência longas DECAEM: cada elo inferencial multiplica incerteza —
  três "prováveis" encadeados como premissas NÃO produzem um "provável" (0,7³ ≈ 0,34).
  O Calibrador desconta explicitamente por comprimento de cadeia.

## Como cada agente usa este protocolo

| Agente | Uso |
|---|---|
| Sintetizador | Classifica força (`estabelecida`→ tende a muito-provável+; `provavel`; `hipotese` → tende a incerto) — proposta inicial |
| Analista ACH | Veredicto comparativo; teto `provável` quando hipóteses rivais seguem vivas |
| Detector de Contradições | Impõe tetos por contradição aberta |
| Calibrador | Autoridade final: combina fatores, aplica tetos e a regra do elo mais fraco, emite os dois eixos |
| Redator | Transcreve EXATAMENTE; escolhe a forma gramatical ("muito provavelmente", "é provável que") sem mudar a faixa |
| Editor | Audita: termo do texto = termo da tabela-mestra, sem exceção |
