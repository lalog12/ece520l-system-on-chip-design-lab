#ifndef FIR_REFERENCE_H
#define FIR_REFERENCE_H
#include <stddef.h>
#include <stdint.h>
#include "coefficients.h"
typedef struct { int16_t history[FIR_TAPS]; } fir_state;
void fir_reset(fir_state *state);
int16_t fir_step(fir_state *state, int16_t sample);
void fir_filter(const int16_t *input, int16_t *output, size_t length);
#endif
