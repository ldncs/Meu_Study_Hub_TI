
programa {
  funcao inicio() {
    //DECLARE AS VARIÁVEIS
    inteiro horas, minutos, segundos, resto

    //LEIA O DADOS INSERIDO PELO USUÁRIO
    leia(segundos)

    //CALCULE O DADO DOS SEGUNDOS INSERIDO PELO USUÁRIO
   
    //descobrindo as horas
    horas = segundos / 3600
    
    //descobrindo o resto
    resto = segundos % 3600

    //descobrindo os minutos
    minutos = resto / 60
    
    //descobrindo os segundos
    segundos = resto % 60

    //DEVOLVA O RESULTADO DO CALCULO EM: HORAS, MINUTOS E SEGUNDOS
    escreva(horas, "\n")
    escreva(minutos, "\n")
    escreva(segundos, "\n")

    
  }
}

/* @exercicio: pws:horas-minutos-e-segundos */
