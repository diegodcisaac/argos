<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/banner-pt-dark.jpg">
  <img src="assets/banner-pt.jpg" alt="Banner. À esquerda, o nome Argos e a frase: Pesquisa com fonte em cada afirmação e grau de certeza em cada conclusão. À direita, a ursa Chocolat em cena">
</picture>

# Argos

**Conduza uma pesquisa em que cada afirmação tem fonte identificada e cada conclusão tem grau de certeza declarado.**

[English version](README.en.md)

Uma pesquisa feita por IA pode soar segura sem mostrar de onde vieram as afirmações. O Argos, uma skill (pacote de instruções para agentes de IA), divide o trabalho em papéis: um coleta, outro verifica, outro tenta refutar a conclusão, e só então um redator escreve o relatório.

## O processo

1. **Definição da pergunta.** Você descreve o que precisa saber, e a IA transforma o assunto em uma pergunta de pesquisa que possa ser respondida.
2. **Aprovação do plano.** A IA apresenta o que vai pesquisar, o que fica de fora, a dimensão do trabalho e o custo, se houver. A coleta só começa com o seu aval.
3. **Coleta.** A busca percorre fontes de naturezas diferentes e inclui os melhores argumentos contra a resposta esperada.
4. **Verificação.** Outros papéis voltam às fontes, agrupam as cópias da mesma notícia e tentam refutar as conclusões.
5. **Relatório.** Só então o redator escreve o documento.

## Entregas

![Chocolat compara dois papéis com uma lupa, ao lado de um arquivo de fichas](assets/chocolat-cena.jpg)

- **Resposta na primeira frase**, com o grau de certeza.
- **Fontes com link**, e cada fato vinculado à sua evidência.
- **Lacunas.** O que ficou sem resposta, onde as fontes divergem e o que mudaria a conclusão.
- **Registro do percurso.** As decisões, as buscas sem resultado e as fontes descartadas.

O [exemplo sobre fidelidade em supermercados de bairro](exemplos/fidelidade-supermercados-de-bairro.md) é uma pesquisa rápida. Ela não encontrou o número principal e informa isso logo no início.

## Dimensão da pesquisa

| Modalidade | Finalidade | Execuções de agente previstas |
|---|---|---|
| Rápida | Um panorama confiável | 8 a 15 |
| Completa | Uma decisão importante | 30 a 80 |
| Atualização | Revisão de uma pesquisa feita com o Argos | 10 a 25 |

Cada execução é uma tarefa entregue a um agente e consome o limite do seu plano de IA. A modalidade completa tem consumo alto. Comece pela rápida e aprofunde se for necessário.

## Como usar

Descreva o seu caso à IA ou adapte um destes pedidos:

- "Preciso entender o mercado de [categoria] antes de uma reunião. Faz uma pesquisa rápida."
- "O que as pessoas estão dizendo sobre [assunto] nos últimos seis meses, e o que os dados mostram?"
- "Estou inclinado a [decisão]. Pesquise a fundo, principalmente o que me faria mudar de ideia."
- "Atualize esta pesquisa: o que mudou desde que ela foi feita?"

Se for usar dados da empresa ou de um cliente, verifique antes se você tem autorização para enviá-los à ferramenta de IA.

## Limites

- **A fonte pode estar errada.** Confira os números principais antes de usá-los.
- **A decisão é sua.** A resposta pode ser "ainda não dá para saber".
- **Páginas pagas ou fechadas não são acessadas.** O relatório registra o que não foi lido.

## Ambientes

No **Claude Code** e no **Cowork**, cada papel pode ser um agente separado, e os verificadores não veem o parecer uns dos outros. No **chat**, a mesma IA executa os papéis em sequência. O método funciona, mas a verificação é menos independente, e o relatório informa essa condição. Nos três ambientes, a busca na web precisa estar ativada.

## Instalação

### No aplicativo Claude, sem terminal

1. Nesta página, clique em **Code** e em **Download ZIP**. Descompacte o arquivo.
2. Abra a pasta `skills` e compacte a pasta `argos`, que está dentro dela.
3. No Claude, abra **Plugins**, clique em **Add** e em **Upload plugin** e envie o arquivo compactado. Se o menu exibir **Customize**, acesse Skills, clique em **+**, em **Create skill** e em **Upload a skill**.
4. Inicie uma conversa e descreva o que você precisa saber.

Se o menu for diferente, consulte a [ajuda oficial](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

### No Claude Code

```
/plugin marketplace add diegodcisaac/argos
/plugin install argos@argos
```

### Em outros agentes, com terminal

```bash
npx skills add diegodcisaac/argos -g
```

Requer [Node.js](https://nodejs.org) 22.20 ou superior. A opção `-g` instala a skill para todos os projetos.

## Ferramentas opcionais

A busca nativa da IA é suficiente. O Argos também pode usar o Monid (serviço pago à parte, para dados de redes sociais) e o [Scrapling](https://github.com/D4Vinci/Scrapling) (leitura de páginas, gratuito), se você já os tiver. Qualquer gasto depende da sua aprovação.

## Personalização

O sistema completo está em [skills/argos](skills/argos), em arquivos de texto: 21 papéis, as regras, os modelos de documento e os três roteiros. O método também pode ser seguido sem IA.

## Créditos

A leitura de redes sociais e as regras de escrita adaptam trabalhos de outros autores. Os nomes e as licenças estão em [CREDITOS.md](CREDITOS.md).

## Autor

<img src="assets/chocolat.png" align="right" width="120" alt="Chocolat, uma ursa marrom com uma pequena flor branca junto à orelha">

[Diego Isaac](https://diegoisaac.com.br) é estrategista de marcas e desenvolve skills de IA para estratégia, marca e comunicação. A Chocolat, sua assistente pessoal de IA, colaborou no projeto. O conto [A ursa que sabia o norte e quis saber o destino](https://diegoisaac.com.br/chocolat.html) imagina como essa parceria começou.

## Licença

[MIT](LICENSE), exceto as partes de terceiros listadas nos créditos.
