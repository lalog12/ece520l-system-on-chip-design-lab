#include "fir_reference.h"
#include <string.h>

void fir_reset(fir_state *state) { memset(state, 0, sizeof(*state)); }

int16_t fir_step(fir_state *state, int16_t sample) {
    int64_t acc = 0;
    int64_t rounded;
    for (int k = FIR_TAPS - 1; k > 0; --k)
        state->history[k] = state->history[k-1];
    state->history[0] = sample;
    for (int k = 0; k < FIR_TAPS; ++k)
        acc += (int64_t)state->history[k] * FIR_COEFFICIENTS[k];
    /* Division of positive magnitudes avoids implementation-defined signed shifts. */
    rounded = ((acc < 0 ? -acc : acc) + INT64_C(16384)) / INT64_C(32768);
    if (acc < 0) rounded = -rounded;
    if (rounded > 32767) rounded = 32767;
    if (rounded < -32768) rounded = -32768;
    return (int16_t)rounded;
}

void fir_filter(const int16_t *input, int16_t *output, size_t length) {
    fir_state state;
    fir_reset(&state);
    for (size_t i = 0; i < length; ++i) output[i] = fir_step(&state, input[i]);
}
