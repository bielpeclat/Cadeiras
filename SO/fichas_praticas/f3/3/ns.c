#include <stdlib.h>
#include <stdio.h>
#include <unistd.h>
// ./ns      5        2
//  [0]     [1]      [2]
int main (int argc, char ** argv) {

    setbuf(stdout, NULL);

    if (argc != 3) {
        printf("args invalidos\n");
        return 1;
    }

    int n = atoi(argv[1]);

    for (int i = 0; i < n; i++) {
        printf("* ");
        sleep(1);
    }
    putchar('\n');

    return 0;
}