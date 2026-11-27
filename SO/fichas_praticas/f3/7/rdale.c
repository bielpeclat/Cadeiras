#include <stdio.h>
#include <string.h>
#include <stdlib.h>

int main (int argc, char **argv) {

    if (argc == 1) {
        printf("Numero de argumentos incorreto, sintax correta: <programa> <palavra>\n");
        return 1;
    }

    char palavra[20];
    int found = 0;

    char *pt[] = {"um", "dois", "tres", "quatro", "cinco"};
    char *en[] = {"eins", "zwei", "drei", "vier", "funf"};

    
    strcpy(palavra, argv[1]);

    for (int i = 0; i < 5; i++) {
        if (strcmp(palavra, pt[i]) == 0) {
            printf("Tradução (alemao): %s\n", en[i]);
            found = 1;
            break;
        }
    }

    if (!found) {
        printf("Tradução inexistente\n");
    }
    
    return 0;
}