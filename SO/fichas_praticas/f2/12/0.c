#include <stdio.h>
#include <stdlib.h>

int main () {

    char nome[100], valor[100];

    printf("Nome da variavel: ");
    scanf("%s", nome);
    printf("Valor da variavel: ");
    scanf("%s", valor);

    if(setenv(nome, valor, 0) != 0) {
        return 1;
    }

    printf("Variavel: %s com valor: %s", nome, valor);
    
    printf("\n\nproximo...\n");

    putenv("rs=GORDO");
    char *v = getenv("rs");
    printf("\n\n%s", v);

    return 0;
}