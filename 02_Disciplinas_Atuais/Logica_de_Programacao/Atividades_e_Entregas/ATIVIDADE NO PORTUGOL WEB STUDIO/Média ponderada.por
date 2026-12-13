programa {
  funcao inicio() {
    //DECLARE AS VARIÁVEIS E SEUS TIPOS
    real media, primeiro, segundo, terceiro

    //COLETE OS DADOS DAS NOTAS DO USUÁRIO
    escreva("Nota da primeira prova:\n")
    leia(primeiro)
    escreva("Nota da segunda prova:\n")
    leia(segundo)
    escreva("Nota da terceira prova:\n")
    leia(terceiro)
    
    //CALCULE OS DADOS COLETADOS DO USUÁRIO 
    media = ((2*(primeiro)) + (3*(segundo)) + (5*(terceiro))) / (2 + 3 + 5)

    //RETORNE O RESULTADO PARA O USUÁRIO
    escreva("\n", media)


    
  }
}

/* @exercicio: pws:media-ponderada */
