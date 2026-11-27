#include <stdio.h>

int main () {

    char text[100];
    
    printf("Texto: \n");
    fgets(text, 100, stdin);
    
    printf("Texto inserido: %s", text);


    return 0;
}