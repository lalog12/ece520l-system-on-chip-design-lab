#include "platform.h"
#include "xil_cache.h"
#include "xparameters.h"
#include "xuartps.h"

static XUartPs uart;
int init_platform(void) {
    XUartPs_Config *config;
    /* Zybo Z7 USB-UART is PS UART1, MIO48/MIO49. Enable only UART1 in the BSP. */
#ifdef SDT
    config = XUartPs_LookupConfig((UINTPTR)0xE0001000U);
#else
    config = XUartPs_LookupConfig(XPAR_XUARTPS_0_DEVICE_ID);
#endif
    if (config == 0 || config->BaseAddress != (UINTPTR)0xE0001000U) return -1;
    if (XUartPs_CfgInitialize(&uart, config, config->BaseAddress) != XST_SUCCESS) return -1;
    if (XUartPs_SetBaudRate(&uart, 115200U) != XST_SUCCESS) return -1;
    XUartPs_SetOperMode(&uart, XUARTPS_OPER_MODE_NORMAL);
    Xil_ICacheEnable();
    Xil_DCacheEnable();
    return 0;
}
void cleanup_platform(void) {
    Xil_DCacheDisable();
    Xil_ICacheDisable();
}
