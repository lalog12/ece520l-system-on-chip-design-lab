#ifndef TEST_XUARTPS_H
#define TEST_XUARTPS_H
#include "xil_io.h"
typedef struct { UINTPTR BaseAddress; } XUartPs_Config;
typedef struct { UINTPTR BaseAddress; } XUartPs;
#define XST_SUCCESS 0
#define XUARTPS_OPER_MODE_NORMAL 0U
#ifdef SDT
XUartPs_Config *XUartPs_LookupConfig(UINTPTR address);
#else
XUartPs_Config *XUartPs_LookupConfig(unsigned short id);
#endif
int XUartPs_CfgInitialize(XUartPs *, XUartPs_Config *, UINTPTR);
int XUartPs_SetBaudRate(XUartPs *, unsigned int);
void XUartPs_SetOperMode(XUartPs *, unsigned char);
#endif
