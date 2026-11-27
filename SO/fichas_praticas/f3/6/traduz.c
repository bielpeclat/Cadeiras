#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

int main () {

    char letra;
    char palavra[20];

    printf("Letra: ");
    scanf("%c", &letra);
    while (getchar() != '\n');

    if (letra == 'x') {
            printf("Fim do programa...\n");
            return 0;
    }
    do {

        printf("Palavra: ");
        scanf("%s", palavra);
        while (getchar() != '\n');

        if (fork() == 0) {
            if (letra == 'i') {
                execl("ding", "ding", palavra, NULL);
            } else if (letra == 'a') {
                execl("dale", "dale", palavra, NULL);
            }
        }
        wait(NULL);

        printf("Letra: ");
        scanf("%c", &letra);
        while (getchar() != '\n');

        if (letra == 'x') {
            break;
        }

    } while (letra != 'x');

    printf("Fim do programa...\n");
    return 0;
}