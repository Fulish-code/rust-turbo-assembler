/***********************************************************
* SUMAPPAL.C
*
* Lee un conjunto de enteros, los guarda en un arreglo y
* despliega su suma. La suma la hace la funcion sumaw(),
* escrita en ensamblador en SUMAW_S.ASM (modelo pequeno),
* SUMAW_SA.ASM (pequeno con arg) o SUMAW_L.ASM (grande).
***********************************************************/
#include <stdio.h>

int sumaw(int *pDatos, int nDatos);

int main(void)
{
    int datos[50];
    int nDatos, i;

    printf("\nNumero de datos: ");
    scanf("%d", &nDatos);
    for(i = 0; i < nDatos; i++)
    {
        printf("\nDato %d: ", i+1);
        scanf("%d", &datos[i]);
    }

    printf("\nLa suma es %d", sumaw(datos, nDatos));
    return 0;
}
