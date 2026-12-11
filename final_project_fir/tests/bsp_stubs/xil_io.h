/* Compile-only BSP declarations; these provide no FPGA emulation. */
#ifndef TEST_XIL_IO_H
#define TEST_XIL_IO_H
#include <stdint.h>
typedef uintptr_t UINTPTR;
uint32_t Xil_In32(UINTPTR address);
void Xil_Out32(UINTPTR address, uint32_t data);
#endif
