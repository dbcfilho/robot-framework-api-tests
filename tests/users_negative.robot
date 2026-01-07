*** Settings ***
Resource    ../resources/keywords.robot
Suite Setup    Criar sessão na API

*** Test Cases ***
Criar post sem title (payload inválido)
    Criar post inválido
    Should Be Equal As Numbers    ${response.status_code}    201
