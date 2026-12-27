<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/banner-en-dark.jpg">
  <img src="assets/banner-en.jpg" alt="Banner. On the left, the name Argos and the line: Research that shows where every claim came from and what still can’t be claimed. On the right, Chocolat the bear at work">
</picture>

# Argos

**Research that shows where every claim came from, and what still can't be claimed.**

[Versão em português](README.md)

> **Language note.** The skill and its reports are in Brazilian Portuguese.

## What it does

![Chocolat compares two papers with a magnifying glass, next to a card file](assets/chocolat-cena.jpg)

1. **You say what you need to know.** The AI helps turn a topic into a question that can be answered.
2. **It shows the plan first.** Scope, size and cost, if any. Nothing starts without your yes.
3. **It collects from different places**, including the best arguments against the expected answer.
4. **Other roles check the work.** They reopen sources, group copies of the same story and try to knock the conclusions down.
5. **You get the report:** the answer with its degree of certainty, sources with links, and a "what we don't know" section.

See [a sample report](exemplos/fidelidade-supermercados-de-bairro.md) (in Portuguese) from a quick run.

| Size | For | Planned agent runs |
|---|---|---|
| Quick | A reliable overview | 8 to 15 |
| Full | An important decision | 30 to 80 |
| Update | Revisiting research made here | 10 to 25 |

Agent runs count toward your AI plan's limits. Start with the quick one, and check the main numbers before you use them.

It works best in Claude Code and Cowork, where each role can be a separate agent. In regular chat the same AI plays every role in turn, so the checking is less independent. Web search must be on.

## Installation

In Claude Code:

```
/plugin marketplace add diegodcisaac/argos
/plugin install argos@argos
```

In other agents, with [Node.js](https://nodejs.org) 22.20 or newer:

```bash
npx skills add diegodcisaac/argos -g
```

In the Claude app, compress the `skills/argos` folder and upload it. See the [official help](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

## Credits and license

The social listening method and the writing rules adapt work by other people, listed in [CREDITOS.md](CREDITOS.md) (in Portuguese). Made by [Diego Isaac](https://diegoisaac.com.br), a brand strategist exploring AI, with the help of Chocolat, the personal AI assistant you see in the pictures. [MIT](LICENSE), except for the third-party parts listed in the credits.
