#include <stdio.h>
#include <unistd.h>

char **environ;

void main (void) {

    for (int i = 0; environ[i] != NULL; i++) 
        printf("%s\n", environ[i]);
    getchar();
}