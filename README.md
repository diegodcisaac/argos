<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/banner-pt-dark.jpg">
  <img src="assets/banner-pt.jpg" alt="Banner. À esquerda, o nome Argos e a frase: Uma pesquisa que mostra de onde veio cada afirmação e o que ainda não dá para afirmar. À direita, a ursa Chocolat em cena">
</picture>

# Argos

**Uma pesquisa em que você vê de onde veio cada afirmação e o que ainda não dá para afirmar.**

[English version](README.en.md)

Você pede uma pesquisa para a IA e recebe um texto seguro de si. Depois alguém pergunta "de onde saiu isso?", e você não sabe responder. Esta skill (um conjunto de instruções para a IA) divide o trabalho: um papel coleta, outro confere, outro tenta derrubar a conclusão e só então alguém escreve.

## Experimente

Copie um destes e complete com o seu caso:

- "Preciso entender o mercado de [categoria] antes de uma reunião. Faz uma pesquisa rápida."
- "O que as pessoas estão dizendo sobre [assunto] nos últimos seis meses, e o que os dados mostram?"
- "Estou inclinado a [decisão]. Pesquise a fundo, principalmente o que me faria mudar de ideia."
- "Atualize esta pesquisa: o que mudou desde que ela foi feita?"

## Como acontece

1. **Você conta o que precisa saber.** A IA ajuda a transformar o assunto em uma pergunta que dá para responder.
2. **Ela mostra o plano.** O que vai pesquisar, o que fica de fora, o tamanho e o custo, se houver. Nada começa sem o seu sim.
3. **Ela coleta de lugares diferentes**, incluindo os melhores argumentos contra a resposta esperada.
4. **Outro papel confere.** Volta às fontes, junta as cópias da mesma notícia e tenta derrubar as conclusões.
5. **Você recebe o relatório.**

## O que você recebe

![Chocolat compara dois papéis com uma lupa, ao lado de um arquivo de fichas](assets/chocolat-cena.jpg)

- **A resposta na primeira frase**, com o grau de certeza.
- **As fontes com link**, e cada fato ligado à sua evidência.
- **O que não sabemos.** O que ficou sem resposta, onde as fontes discordam e o que mudaria a conclusão.
- **O registro do caminho.** As decisões, as buscas que não deram em nada e as fontes descartadas.

**Veja um exemplo:** [uma pesquisa rápida sobre fidelidade em supermercados de bairro](exemplos/fidelidade-supermercados-de-bairro.md). Ela não achou o número principal, e diz isso logo no começo.

## Qual tamanho escolher

| Tamanho | Para quê | Execuções de agente previstas |
|---|---|---|
| Rápida | Um panorama confiável | 8 a 15 |
| Completa | Uma decisão importante | 30 a 80 |
| Atualização | Rever uma pesquisa feita aqui | 10 a 25 |

Cada execução é uma tarefa entregue a um agente e consome o limite do seu plano de IA. A completa consome bastante. Comece pela rápida: dá para aprofundar depois.

## O que ela não faz

- **Não garante que a fonte esteja certa.** Confira os números principais antes de usar.
- **Não decide por você.** A resposta pode ser "ainda não dá para saber".
- **Não entra em página paga ou fechada.** Ela registra que não conseguiu ler.

Vai usar dados da empresa ou de um cliente? Veja antes se você pode enviá-los para a ferramenta de IA.

## Onde funciona melhor

No **Claude Code** e no **Cowork**, cada papel pode ser um agente separado, e quem confere não vê o parecer dos outros. No **chat**, a mesma IA faz os papéis um depois do outro. Funciona, mas a conferência é menos independente, e o relatório avisa. Nos três, a busca na web precisa estar ligada.

## Instalação

### No aplicativo Claude, sem terminal

1. Nesta página, clique em **Code**, depois em **Download ZIP**, e descompacte o arquivo.
2. Abra a pasta `skills` e compacte a pasta `argos` que está dentro dela.
3. No Claude, abra **Plugins**, clique em **Add** e em **Upload plugin**, e envie o arquivo. Se o seu menu mostrar **Customize**, vá em Skills, clique em **+**, em **Create skill** e em **Upload a skill**.
4. Abra uma conversa e conte o que precisa saber.

Se o menu estiver diferente, veja a [ajuda oficial](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

### No Claude Code

```
/plugin marketplace add diegodcisaac/argos
/plugin install argos@argos
```

### Em outros agentes, com terminal

```bash
npx skills add diegodcisaac/argos -g
```

Precisa do [Node.js](https://nodejs.org) 22.20 ou mais novo. O `-g` instala para todos os seus projetos.

## Ferramentas opcionais

A busca da própria IA basta. Quem já usa o Monid (serviço pago à parte, para dados de redes sociais) ou o [Scrapling](https://github.com/D4Vinci/Scrapling) (leitura de páginas, gratuito) pode aproveitar os dois. Gasto só acontece com a sua aprovação.

## Quer mudar alguma coisa?

O sistema inteiro está em [skills/argos](skills/argos): 21 papéis, as regras, os modelos de documento e os três roteiros, em texto comum. Também dá para seguir como método, sem IA.

## Créditos

O modo de ler redes sociais e as regras de escrita adaptam trabalhos de outras pessoas. Os nomes e as licenças estão em [CREDITOS.md](CREDITOS.md).

## Autor

<img src="assets/chocolat.png" align="right" width="120" alt="Chocolat, uma ursa marrom com uma pequena flor branca junto à orelha">

Feito por [Diego Isaac](https://diegoisaac.com.br), estrategista de marcas explorando a IA, com a ajuda da Chocolat, a assistente pessoal de IA que aparece nas imagens desta página.

## Licença

[MIT](LICENSE), exceto as partes de terceiros listadas nos créditos.
