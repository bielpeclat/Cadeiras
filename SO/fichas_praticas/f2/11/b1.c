#include <stdio.h>
#include <unistd.h>

void main (int argc, char** argv, char** envp) {

    for (int i = 0; envp[i] != NULL; i++) 
        printf("%s\n", envp[i]);
    getchar();
}