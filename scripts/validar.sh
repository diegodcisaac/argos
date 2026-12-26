#!/usr/bin/env bash
# Confere a estrutura da skill. Uso: bash scripts/validar.sh
set -u
cd "$(dirname "$0")/.."
erros=0
falha() { echo "ERRO: $1"; erros=$((erros + 1)); }
S=skills/argos

[ "$(head -1 $S/SKILL.md)" = "---" ] || falha "SKILL.md sem cabeçalho"
grep -q '^name: argos$' $S/SKILL.md || falha "name diferente da pasta"
tam=$(sed -n 's/^description: //p' $S/SKILL.md | head -1 | wc -m | tr -d ' ')
{ [ "$tam" -gt 1 ] && [ "$tam" -le 1024 ]; } || falha "description com $tam caracteres (1 a 1024)"

n=$(find $S/agentes -name '*.md' | wc -l | tr -d ' ')
[ "$n" -eq 21 ] || falha "esperados 21 papéis, encontrados $n"

# Caminhos citados dentro da skill (projetos/ e memoria/ ficam com a pessoa)
while read -r alvo; do
  [ -e "$S/$alvo" ] || falha "caminho citado não existe: $alvo"
done < <(grep -rohE '`(agentes|protocolos|templates|workflows|ferramentas|orquestrador|licencas)/[^` ]*`' $S | tr -d '`' | grep -v '[<*[]' | sort -u)

# Links relativos
while IFS= read -r md; do
  while read -r alvo; do
    [ -e "$(dirname "$md")/$alvo" ] || falha "$md: link quebrado para $alvo"
  done < <(grep -oE '\]\([^)#]+' "$md" | sed 's/^](//' | grep -v '^http' | sort -u)
done < <(find . -name '*.md' -not -path './.git/*')

for f in README.md README.en.md LICENSE CREDITOS.md CHANGELOG.md; do [ -f "$f" ] || falha "falta $f"; done
for j in .claude-plugin/marketplace.json .claude-plugin/plugin.json; do
  python3 -c "import json,sys; json.load(open(sys.argv[1]))" "$j" 2>/dev/null || falha "$j: JSON inválido"
done

if [ "$erros" -eq 0 ]; then echo "Tudo certo: $n papéis, description com $tam caracteres."; else echo "$erros erro(s)."; exit 1; fi
