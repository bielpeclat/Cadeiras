#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

int main () {

    setbuf(stdout, NULL);
    
    char idioma;
    char palavra[20];

    printf("Palavra: ");
    scanf("%s", palavra);
    
    printf("Idioma: ");
    scanf(" %c", &idioma);

    if (fork() == 0) {
        if (idioma == 'i') {
            execl("rding", "rding", palavra, NULL);
        } else if (idioma == 'a') {
            execl("rdale", "rdale", palavra, NULL);
        }
    }

    wait(NULL);

    return 0;
}