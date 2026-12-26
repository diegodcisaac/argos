# Protocolo: Rastreabilidade e Citação

> Obedecido por: todos. Define o sistema de IDs que costura o pipeline e as regras de
> citação que tornam o relatório auditável.

## A cadeia de rastreabilidade

Toda afirmação do relatório final resolve para uma cadeia completa:

```
Frase do relatório
  → conclusão da tabela-mestra (confiança calibrada + fundamentação)
    → claims [E-xxx] da cadeia de sustentação
      → fontes [S-xxx] com rating Admiralty
        → documento/página original (URL/localização + data de acesso)
```

Se qualquer elo faltar, a afirmação não é publicável. Esta é a definição operacional de
"bem validado" do sistema inteiro.

## Sistema de IDs

| Prefixo | Objeto | Emitido por | Regras |
|---|---|---|---|
| `Q-x[.y[.z]]` | Sub-questão da árvore | Decompositor | Hierárquico; nunca renumerado (poda mantém o ID com status `podada`) |
| `S-xxx` | Fonte | Auditor de Fontes | Sequencial; um ID por fonte (não por citação); descartada mantém ID + motivo |
| `E-xxx` | Claim de evidência | Extrator | Sequencial; atômico; herda S-xxx e rating |
| `L-xx` | Lacuna | Crítico de Completude | Sequencial; com criticidade e destino |
| `C-xx` | Contradição | Detector de Contradições | Sequencial; com diagnóstico e destino |
| `H-x` | Hipótese (ACH) | Analista de Hipóteses | Local à matriz; matriz referencia Q-x |

Regras gerais:

1. **IDs nunca são reciclados nem renumerados.** Objeto morto mantém ID + status. A
   história do pipeline precisa ser reconstruível.
2. **Referência cruzada sempre por ID**, nunca por descrição ("o estudo da consultoria"
   quebra quando houver dois).
3. **Um objeto, um ID.** Se dois coletores acharam a mesma fonte, o Auditor unifica.
   Claims quase-iguais de recortes diferentes são objetos diferentes (IDs diferentes).

## Regras de citação no relatório

1. **Afirmação factual cita claim, não fonte:** "A receita cresceu 40% em 2025
   [E-031]". O claim carrega a fonte, o rating e o pedigree — citar `[S-012]` cru
   perde essa camada.
2. **Multi-claim quando a frase compõe**: "cresceu 40% [E-031] e lidera o segmento
   [E-032]".
3. **Inferência declara-se como tal**: "a evidência sugere [E-031, E-047 + inferência]".
4. **Opinião é atribuída**: "para [ator qualificado], ... [E-055]" (E-055 é o claim
   de que o ator sustenta isso — classe `opiniao-atribuida`).
5. **Números carregam recorte na primeira menção**: valor + unidade + período +
   definição quando a definição for disputada no tema.
6. **Apêndice obrigatório**: tabela de fontes citadas (S-xxx → identificação completa,
   **link completo e clicável**, rating, data de acesso) + ledger dos claims citados (E-xxx → texto, fonte, rating).
   O leitor auditor não deve precisar de nenhum artefato interno para verificar o
   relatório.

## Proveniência mínima por tipo de fonte (registrada em S-xxx)

| Tipo | Campos obrigatórios |
|---|---|
| Página web | URL, veículo, autor (ou "não assinado"), data de publicação, data de acesso |
| Acadêmica | Autores, ano, título, veículo, DOI/URL, status de revisão |
| Documento primário | Emissor, tipo, identificador oficial, data, repositório, localização interna (p./seção) |
| Dataset | Publicador, nome, versão/ano, URL, variáveis usadas, data de extração |
| Audiovisual | Emissor, título, data, URL, minuto:segundo dos trechos usados |

Todo registro de fonte inclui também o **instrumento** de coleta
(`websearch | webfetch | monid(<endpoint>) | scrapling(<fetcher>) | skill(<nome>)` —
ver `ferramentas/README.md`): o instrumento afeta a auditabilidade e o Verificador da
Fase 5 precisa saber por onde re-abrir a fonte.

Conteúdo volátil (páginas que mudam): sempre que possível, preservar snapshot/arquivo
(`projetos/<slug>/snapshots/` + hash) e registrar o caminho junto à URL viva.

Fonte âncora institucional (a que sustenta a série ou a conclusão central): snapshot
obrigatório na primeira captura. Arquivos oficiais também saem do ar.

O link acompanha a fonte do achado ao relatório: coletor registra, Auditor confere,
Redator publica. Documento sem endereço público recebe `sem-link` e o motivo.

## Anti-padrões de citação

- **Citação decorativa**: [E-xxx] pendurado numa frase que o claim não sustenta como
  escrita. (É o que a auditoria amostral do Editor caça.)
- **Lavagem de incerteza**: citar claim `hipotese` sob frase assertiva sem modalizador.
- **Empilhamento**: 6 IDs na mesma frase para parecer robusta — se dois claims são do
  mesmo cluster de origem, empilhar não adiciona independência, só volume.
- **Fonte-fantasma**: URL sem data de acesso, "relatório da empresa" sem identificador.
  Proveniência incompleta = fonte não-verificável = elo quebrado.
