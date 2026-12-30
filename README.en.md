<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/banner-en-dark.jpg">
  <img src="assets/banner-en.jpg" alt="Banner. On the left, the name Argos and the line: Research with a source for every claim and a degree of certainty for every conclusion. On the right, Chocolat the bear at work">
</picture>

# Argos

**Conduct research in which every claim has an identified source and every conclusion has a stated degree of certainty.**

[Versão em português](README.md)

> **Language note.** The skill and its reports are in Brazilian Portuguese.

Research done by AI can sound confident without showing where the claims came from. Argos, a skill (a package of instructions for AI agents), divides the work into roles: one collects, another verifies, another tries to refute the conclusion, and only then does a writer produce the report.

## The process

1. **Defining the question.** You describe what you need to know, and the AI turns the subject into a research question that can be answered.
2. **Approving the plan.** The AI presents what it will research, what stays out, the size of the work and the cost, if any. Collection starts only with your approval.
3. **Collection.** The search covers sources of different kinds and includes the best arguments against the expected answer.
4. **Verification.** Other roles return to the sources, group copies of the same story and try to refute the conclusions.
5. **Report.** Only then does the writer produce the document.

## Deliverables

![Chocolat compares two papers with a magnifying glass, next to a card file](assets/chocolat-cena.jpg)

- **Answer in the first sentence**, with the degree of certainty.
- **Sources with links**, and each fact tied to its evidence.
- **Gaps.** What remained unanswered, where the sources diverge and what would change the conclusion.
- **Record of the process.** The decisions, the searches with no results and the discarded sources.

The [example on loyalty in neighborhood supermarkets](exemplos/fidelidade-supermercados-de-bairro.md) (in Portuguese) is a quick run. It did not find the main number and says so at the very beginning.

## Research size

| Mode | Purpose | Planned agent runs |
|---|---|---|
| Quick | A reliable overview | 8 to 15 |
| Full | An important decision | 30 to 80 |
| Update | Review of research done with Argos | 10 to 25 |

Each run is a task handed to an agent and counts toward your AI plan's limits. The full mode has high consumption. Start with the quick one and go deeper if necessary.

## How to use it

Describe your case to the AI or adapt one of these requests:

- "I need to understand the [category] market before a meeting. Do a quick research."
- "What have people been saying about [subject] in the last six months, and what does the data show?"
- "I'm leaning toward [decision]. Research it thoroughly, especially what would change my mind."
- "Update this research: what has changed since it was done?"

If you plan to use company or client data, check first that you are authorized to send it to the AI tool.

## Limits

- **The source may be wrong.** Check the main numbers before you use them.
- **The decision is yours.** The answer may be "it is not yet possible to know".
- **Paid or closed pages are not accessed.** The report records what was not read.

## Environments

In **Claude Code** and **Cowork**, each role can be a separate agent, and the verifiers do not see one another's assessments. In **chat**, the same AI performs the roles in sequence. The method works, but the verification is less independent, and the report states this condition. In all three environments, web search must be enabled.

## Installation

### In the Claude app, without a terminal

1. On the [main page of the repository](https://github.com/diegodcisaac/argos), click **Code**, then **Download ZIP**. Unzip the file.
2. Open the `skills` folder and compress the `argos` folder inside it.
3. In Claude, open **Plugins**, click **Add**, then **Upload plugin**, and send the compressed file. If the menu shows **Customize**, go to Skills, click **+**, then **Create skill** and **Upload a skill**.
4. Start a conversation and describe what you need to know.

If the menu differs, see the [official help](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

### In Claude Code

```
/plugin marketplace add diegodcisaac/argos
/plugin install argos@argos
```

### In other agents, with a terminal

```bash
npx skills add diegodcisaac/argos -g
```

Requires [Node.js](https://nodejs.org) 22.20 or later. The `-g` option installs the skill for all projects.

## Optional tools

The AI's native search is sufficient. Argos can also use Monid (a separate paid service for social media data) and [Scrapling](https://github.com/D4Vinci/Scrapling) (free page reading), if you already have them. Any expense depends on your approval.

## Customization

The complete system is in [skills/argos](skills/argos), in text files: 21 roles, the rules, the document templates and the three workflows. The method can also be followed without AI.

## Credits

The social media reading and the writing rules adapt work by other authors. Names and licenses are in [CREDITOS.md](CREDITOS.md) (in Portuguese).

## Author

<img src="assets/chocolat.png" align="right" width="120" alt="Chocolat, a brown bear with a small white flower by her ear">

[Diego Isaac](https://diegoisaac.com.br) is a brand strategist who develops AI skills for strategy, branding and communication. Chocolat, the author's personal AI assistant, collaborated on the project. The tale [A ursa que sabia o norte e quis saber o destino](https://diegoisaac.com.br/chocolat.html), in Portuguese, imagines how that partnership began.

## License

[MIT](LICENSE), except for the third-party parts listed in the credits.
