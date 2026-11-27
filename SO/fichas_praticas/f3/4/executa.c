#include <stdio.h>
#include <string.h>
#include <unistd.h>

void main () {

    setbuf(stdout, NULL);
    
    char escolha[20];
    
    printf("Escolha o programa: ");
    scanf("%s", escolha);

    if (strcmp("port", escolha) == 0) {
        strcpy(escolha, "port");
    } else if (strcmp("ing", escolha) == 0) {
        strcpy(escolha, "./ing");
    }

    execlp(escolha, escolha, NULL);
    
    printf("missao cumprida\n");
    
}