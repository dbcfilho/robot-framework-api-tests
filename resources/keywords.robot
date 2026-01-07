*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com

*** Keywords ***
Criar sessão na API
    Create Session    jsonplaceholder    ${BASE_URL}

Criar post válido
    ${payload}=    Create Dictionary    title=Teste QA    body=Robot Framework    userId=1
    ${response}=   POST On Session    jsonplaceholder    /posts    json=${payload}
    Set Suite Variable    ${response}

Criar post inválido
    ${payload}=    Create Dictionary    body=Robot Framework
    ${response}=   POST On Session    jsonplaceholder    /posts    json=${payload}
    Set Suite Variable    ${response}
