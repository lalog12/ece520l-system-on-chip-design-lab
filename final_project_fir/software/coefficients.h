#ifndef FIR_COEFFICIENTS_H
#define FIR_COEFFICIENTS_H
#include <stdint.h>
#define FIR_TAPS 16
static const int16_t FIR_COEFFICIENTS[FIR_TAPS] = {
    -42, -177, -406, -352, 669, 2961, 5846, 7885, 7885, 5846, 2961, 669, -352, -406, -177, -42
};
#endif
