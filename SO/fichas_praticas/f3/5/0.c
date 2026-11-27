#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

void main () {

    int a = 10;
    if (fork() == 0)
        a++;
    else
        a--;

    printf("\na = %d\n", a);
}