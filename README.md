# my-skills

Repositório central de skills compartilhadas entre projetos e ferramentas de agentes. Cada pasta de skill na raiz contém um `SKILL.md` e seus arquivos auxiliares.

## Instalação

```bash
bash install.sh
```

O instalador cria um link simbólico por skill nos diretórios globais `~/.agents/skills`, `~/.codex/skills`, `~/.claude/skills` e `~/.config/opencode/skills`. Os diretórios são criados quando necessário. Cada ferramenta precisa reconhecer seu respectivo diretório para disponibilizar as skills.

Os links apontam para este checkout: alterações nas skills ficam disponíveis pelo mesmo caminho. Não mova nem apague o checkout sem recriar os links. Outras skills instaladas permanecem intactas; em caso de conflito de nome, o instalador preserva a entrada existente, informa o conflito e retorna erro. Executá-lo novamente mantém os links já corretos.

## Adicionar uma skill

Crie uma pasta na raiz com um `SKILL.md` e execute `bash install.sh` novamente. Reinicie os agentes em execução para que descubram a nova skill. Para compartilhá-la em outra máquina, inclua seus arquivos no Git e execute o instalador no novo checkout.
