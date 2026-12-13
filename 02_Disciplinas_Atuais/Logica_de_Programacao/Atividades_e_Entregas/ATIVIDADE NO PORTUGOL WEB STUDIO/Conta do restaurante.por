programa {
  funcao inicio() {
    //DECLARE AS VARIÁVEIS
    real valor_conta, tax_serv, divisao_conta, valor_total
    inteiro num_pessoas
    
    //COLETE AS VARIÁVEIS DOS USUÁRIOS
    escreva("Valor da conta:")
    leia(valor_conta)
    escreva("Quantidade de pessoas:")
    leia(num_pessoas)

    //CALCULE OS DADOS OBTIDOS DOS USUÁRIOS
    tax_serv = 0.10
    valor_total = valor_conta + (valor_conta * tax_serv)
    divisao_conta = valor_total / num_pessoas

    //DEVOLVA O RESULTADO DOS CALCULOS
    escreva(valor_total)
    escreva(divisao_conta)
    



  }
}

/* @exercicio: pws:conta-do-restaurante */
