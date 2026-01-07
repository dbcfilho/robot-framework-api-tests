*** Settings ***
Resource    ../resources/keywords.robot
Library     Collections
Suite Setup    Criar sessão na API

*** Test Cases ***
Criar post com dados válidos
    Criar post válido
    Should Be Equal As Numbers    ${response.status_code}    201
    Dictionary Should Contain Key    ${response.json()}    id
