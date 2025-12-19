# Bash File Manager

Script interativo em **Bash** para gerenciamento básico de arquivos e diretórios no Linux, com menu, validações e sistema de logs.

## 📌 Funcionalidades

- Criar diretórios
- Criar arquivos com extensão personalizada
- Editar arquivos existentes
- Ler arquivos (em desenvolvimento)
- Mover arquivos (em desenvolvimento)
- Copiar arquivos (em desenvolvimento)
- Registro de ações em log (`INFO` e `ERROR`)
- Menu interativo usando `select` e `case`

## 🛠 Tecnologias

- Bash
- Comandos GNU/Linux (`mkdir`, `touch`, `nano`, `cp`, `mv`, `cat`, `date`, `whoami`)

## 📂 Estrutura do Projeto

bash-file-manager/
├── file_manager.sh
├── README.md
└── registro.log # (ignorado pelo Git)


## ▶️ Como executar

1. Dê permissão de execução ao script:

```bash
chmod +x file_manager.sh

    Execute:

./file_manager.sh

🧾 Logs

Todas as ações são registradas no arquivo registro.log no formato:

YYYY-MM-DD HH:MM:SS | [INFO/ERROR] Mensagem
Usuário: nome_do_usuario

Exemplo:

2025-12-18 20:54:07 | [INFO] Arquivo Criado
Usuário: celso


👤 Autor

Celso


---
