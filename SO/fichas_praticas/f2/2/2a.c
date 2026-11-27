#include <stdio.h>

int main () {

    float num;
    char texto[5];
    
    printf("numero: ");
    scanf("%f", &num);

    num *= num; 

    printf("ao quadrado: %.2f\n", num);
    
    scanf("%s", texto);
    
    return 0;
}