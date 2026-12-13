programa {
  funcao inicio() {
    //DECLARE AS VARIÁVEIS E SEUS TIPOS
    inteiro hi, mi, hf, mf, tempo, hr, mr

    //CALCULE QUANTAS HORAS PASSOU DO INICIO ATÉ O FIM
    escreva("Informe a hora que começou:\n")
    leia(hi)
    escreva("Informe os minutos que começou:\n")
    leia(mi)

    escreva("Informe a hora que finalizou:\n")
    leia(hf)
    escreva("Informe os minutos que finalizou:\n")
    leia(mf)



    tempo =  (hf * 60 + mf) - (hi * 60 + mi)

    hr = tempo / 60
    mr = tempo % 60

    //RETORNE AO USUÁRIO O TEMPO QUE PASSOU
    escreva("\n", hr)
    escreva("\n", mr)



    
  }
}

/* @exercicio: pws:duracao-entre-horarios */
