# Ferramenta: Scrapling (extração direta em Python)

> Usada por: coletores da Fase 2 quando a sonda de capacidade confirma egress aberto
> para os hosts-alvo. **Opcional.** Em ambiente com rede restrita, a maioria
> dos alvos fica bloqueada; o uso pleno pede execução local ou rede aberta. O modo da
> biblioteca feito para passar por proteção contra robôs não é usado aqui.

## O que é

Framework open source (BSD-3, gratuito, sem componentes pagos) de extração web:
requisições HTTP, automação de browser via
Playwright, seletores adaptativos que sobrevivem a mudanças de layout, e spiders para
crawl em lote com pause/resume.

## Instalação

```bash
pip install "scrapling[fetchers]"   # o extra [fetchers] é OBRIGATÓRIO
                                    # (o pacote base não traz curl_cffi)
scrapling install                   # browsers para o modo dinâmico
```

Em ambiente com Chromium pré-instalado (ex.: Claude Code remoto:
`PLAYWRIGHT_BROWSERS_PATH=/opt/pw-browsers`), o `DynamicFetcher` pode usar o Chromium
existente — não rodar `playwright install`.

## Os dois fetchers — escada de esforço

Usar sempre o degrau MAIS BAIXO que resolve (custo, velocidade e pegada crescem):

| Degrau | Fetcher | Quando |
|---|---|---|
| 1 | `Fetcher` (HTTP puro) | Página estática |
| 2 | `DynamicFetcher` (Playwright/Chromium) | Conteúdo carregado por JS |

```python
from scrapling.fetchers import Fetcher
page = Fetcher.get(url)                       # degrau 1
dados = page.css('.selector::text').getall()  # css/xpath/texto/regex/similaridade
```

Falhou o degrau 2 também? O alvo não quer ser lido por máquina → registrar
`inacessivel` e procurar outra fonte. **Não contornar o bloqueio.**

## Papéis no pipeline

1. **Leitura profunda além do WebFetch**: extrair a página INTEIRA estruturada
   (tabelas, listas, metadados) quando o resumo do WebFetch não basta para o claim.
2. **Extração em lote**: N páginas do mesmo site (ex.: todas as notas de um regulador
   no período) com um spider — proibido sem revisar robots e com rate limit educado.
3. **Snapshots auditáveis**: fonte volátil sustentando claim relevante →
   `page.body` salvo em `projetos/<slug>/snapshots/S-xxx_<data>.html` + hash SHA-256
   registrado no Registro de Fontes. É a versão forte da rastreabilidade: o Verificador
   da Fase 5 audita contra o snapshot mesmo se a página mudar.
4. **Seletores adaptativos em monitoramento**: no workflow de atualização, re-extrair
   as mesmas grandezas das mesmas páginas mesmo após redesign (`adaptive=True`).

## Regras de uso

- **Só roda onde a sonda confirmou egress.** Proxy corporativo devolvendo 403 no
  CONNECT = política de rede, não bug: registrar e usar fallback (nunca tentar burlar
  o proxy nem desligar verificação TLS).
- **Só conteúdo público**: nada que exija login ou pagamento, nada de burlar paywall,
  nada de volume abusivo.
- **Rate limit**: ≥2s entre requisições ao mesmo host; lotes grandes em horário de
  baixa; parar no primeiro sinal de bloqueio ativo.
- **Proveniência**: `instrumento: scrapling(fetcher-usado)` + URL + data/hora +
  caminho do snapshot quando houver.

## Limitações conhecidas

- Python 3.10+; browsers ocupam espaço em disco (relevante em container com quota).
- Egress restrito neutraliza os degraus 1–2 (só hosts da allowlist).
- Seletor adaptativo reduz, não elimina, quebra por redesign — validar amostra após
  qualquer mudança de layout detectada.
