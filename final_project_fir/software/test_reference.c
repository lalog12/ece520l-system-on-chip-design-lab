/* Host test runner; do not import this file into the Vitis application. */
#include <stdio.h>
#include <stdlib.h>
#include "fir_reference.h"
int main(int argc, char **argv) {
    if (argc != 2) { fprintf(stderr,"Usage: test_reference data/test_vectors.txt\n"); return 1; }
    FILE *f = fopen(argv[1],"r");
    if (!f) return 1;
    int count, case_id, previous=-1, n, x, expected, actual;
    fir_state state;
    if (fscanf(f,"%d",&count) != 1) { fclose(f); return 1; }
    for (int i=0; i<count; ++i) {
        if (fscanf(f,"%d %d %d %d",&case_id,&n,&x,&expected) != 4) {
            fclose(f); return 1;
        }
        if (case_id != previous) { fir_reset(&state); previous=case_id; }
        actual=fir_step(&state,(int16_t)x);
        if (actual != expected) {
            fprintf(stderr,"C mismatch case=%d n=%d expected=%d actual=%d\n",case_id,n,expected,actual);
            fclose(f); return 1;
        }
    }
    fclose(f);
    printf("PASS: C reference %d vectors, exact match\n",count);
    return 0;
}
