# Automação de Testes de API com Robot Framework

Projeto prático de automação de testes funcionais em APIs REST utilizando Robot Framework e RequestsLibrary.

## Objetivo

Demonstrar experiência prática em testes automatizados, validação de respostas, testes de contrato simples e documentação de defeitos.

## Tecnologias Utilizadas

- Python
- Robot Framework
- RequestsLibrary
- API pública JSONPlaceholder

## Tipos de Testes Implementados

- Testes funcionais (POST e GET)
- Cenários positivos
- Cenários negativos
- Validação de status code
- Validação de payload
- Validação de contrato (campos obrigatórios)
- Documentação de bugs

## Estrutura do Projeto

```text
robot-framework-api-tests/
├── tests/
│   ├── users_positive.robot
│   ├── users_negative.robot
│   └── posts_get.robot
├── resources/
│   └── keywords.robot
├── bugs/
│   └── bug_001_payload_invalido.md
├── reports/
├── requirements.txt
└── README.md
```

## Pré-requisitos

- Python 3.10 ou superior
- pip
- Ambiente virtual Python (recomendado)

## Instalação

```text
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

## Execução dos Testes
```text
robot -d reports tests/
```

## Resultados

Após a execução, os relatórios HTML são gerados automaticamente no diretório reports/:
-report.html
-log.html
Esses relatórios apresentam o status dos testes, logs detalhados e evidências da execução.

## Observações

Este projeto utiliza uma API pública destinada a testes. Alguns comportamentos considerados inválidos em ambientes reais são aceitos pela API e foram documentados como defeitos para fins de demonstração de práticas de QA.
