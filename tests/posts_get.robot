*** Settings ***
Resource    ../resources/keywords.robot
Library     Collections
Suite Setup    Criar sessão na API

*** Test Cases ***
Listar posts com sucesso
    ${response}=    GET On Session    jsonplaceholder    /posts
    Should Be Equal As Numbers    ${response.status_code}    200

    ${lista}=    Set Variable    ${response.json()}
    Should Not Be Empty    ${lista}

    ${primeiro_post}=    Get From List    ${lista}    0
    Dictionary Should Contain Key    ${primeiro_post}    userId
    Dictionary Should Contain Key    ${primeiro_post}    id
    Dictionary Should Contain Key    ${primeiro_post}    title
    Dictionary Should Contain Key    ${primeiro_post}    body
