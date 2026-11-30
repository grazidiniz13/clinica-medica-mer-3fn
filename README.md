# MER, Normalização (3FN) e Modelo Lógico — Clínica Médica

## 1. Modelagem Conceitual (MER) e Cardinalidades

- **Entidades e atributos principais:**
  - **Paciente:** `paciente_id` (identificador), `nome`, `cpf`, `telefone`.
  - **Médico:** `medico_id` (identificador), `nome`, `crm`, `especialidade`.
  - **Consulta:** `consulta_id` (identificador), `data_hora`, `valor_consulta`, `status`.
  - **Exame:** `exame_id` (identificador), `nome_exame`, `valor_base`.
  - **Pagamento:** `pagamento_id` (identificador), `valor_pago`, `forma_pagamento`, `pago_em`.
- **Cardinalidades:**
  - **Paciente (1:N) Consulta:** um paciente pode agendar várias consultas; cada consulta pertence a um paciente.
  - **Médico (1:N) Consulta:** um médico pode realizar várias consultas; cada consulta é atendida por um médico.
  - **Consulta (1:1) Pagamento:** cada consulta possui seu registro de pagamento vinculado.
  - **Consulta (N:N) Exame:** uma consulta pode solicitar vários exames e um exame pode aparecer em várias consultas (resolvido no modelo lógico pela tabela associativa `consulta_exames`).

Diagrama disponível em `mer/diagrama_mer.svg`:

```text
[PACIENTE] (1) ──────< (N) [CONSULTA] (N) >────── (1) [MEDICO]
                              │  \
                             (1)  \ (N:N via consulta_exames)
                              │    ▼
                             (1)  [EXAME]
                         [PAGAMENTO]