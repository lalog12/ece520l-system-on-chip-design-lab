/* ECE 520/L, Part 2: Zybo Z7 Pmod ALS terminal application. */
#include <stdlib.h>
#include <ctype.h>
#include "platform.h"
#include "xil_io.h"
#include "xil_printf.h"
#include "sleep.h"

#define SPI_CTRL_BASE       0x43C00000U
#define FPGA_REV_REG        0x00U
#define SW_RST_REG          0x04U
#define SPI_CTRL_REG        0x08U
#define SPI_STATUS_REG      0x0CU
#define SPI_TX_REG          0x10U
#define SPI_RX_REG          0x14U
#define SPI_CLK_DIV_REG     0x18U

#define EXPECTED_REV        0x52000006U
#define START_BIT           1U
#define ENABLE_BIT          2U
#define BUSY_BIT            1U
#define DONE_BIT            2U
#define SYS_CLK_HZ          50000000U
#define MAX_POLLS           2000U

static u32 read_reg(u32 offset) { return Xil_In32(SPI_CTRL_BASE + offset); }
static void write_reg(u32 offset, u32 value) { Xil_Out32(SPI_CTRL_BASE + offset, value); }
static unsigned light_level(u32 frame) { return (frame >> 5) & 0xFFU; }

static void show_menu(void)
{
    xil_printf("\r\nEduardo | SPI ambient light sensor\r\n"
               "1  Read light once\r\n2  Enable SPI\r\n3  Disable SPI\r\n"
               "4  Show registers and last light level\r\n5  Set clock divider (hex)\r\n"
               "6  Take 16 samples (min, average, max)\r\n"
               "h  Show menu\r\nr  Software reset\r\n");
}

/* STATUS reads clear DONE. Remember completion across polls in case BUSY
 * is still high when DONE is first seen. A disabled START must time out. */
static int read_frame(u32 *frame)
{
    unsigned i;
    int saw_done = 0;
    for (i = 0; i < MAX_POLLS; ++i) {
        if ((read_reg(SPI_STATUS_REG) & BUSY_BIT) == 0U) break;
        usleep(1);
    }
    if (i == MAX_POLLS) {
        xil_printf("TIMEOUT: SPI was already busy.\r\n");
        return 0;
    }

    u32 enable = read_reg(SPI_CTRL_REG) & ENABLE_BIT;
    write_reg(SPI_TX_REG, 0U);
    write_reg(SPI_CTRL_REG, enable | START_BIT);
    for (i = 0; i < MAX_POLLS; ++i) {
        u32 status = read_reg(SPI_STATUS_REG);
        if (status & DONE_BIT) saw_done = 1;
        if (saw_done && !(status & BUSY_BIT)) {
            *frame = read_reg(SPI_RX_REG) & 0xFFFFU;
            return 1;
        }
        usleep(1);
    }
    if (enable)
        xil_printf("TIMEOUT: transfer did not complete.\r\n");
    else
        xil_printf("TIMEOUT: SPI is disabled. Press 2 to enable it.\r\n");
    return 0;
}

static void show_registers(void)
{
    static const struct { const char *name; u32 offset; } regs[] = {
        {"FPGA_REV_REG", FPGA_REV_REG}, {"SW_RST_REG", SW_RST_REG},
        {"SPI_CTRL_REG", SPI_CTRL_REG}, {"SPI_STATUS_REG", SPI_STATUS_REG},
        {"SPI_TX_REG", SPI_TX_REG}, {"SPI_RX_REG", SPI_RX_REG},
        {"SPI_CLK_DIV_REG", SPI_CLK_DIV_REG}
    };
    unsigned i;
    for (i = 0; i < sizeof(regs) / sizeof(regs[0]); ++i) {
        u32 value = read_reg(regs[i].offset);
        xil_printf("%s (+0x%02x) = 0x%08x\r\n", regs[i].name, regs[i].offset, value);
        if (regs[i].offset == SPI_RX_REG)
            xil_printf("Last light level = %d / 255\r\n", (int)light_level(value));
    }
}

static void set_divider(void)
{
    char line[16], *end;
    unsigned len = 0;
    int overflow = 0;
    xil_printf("CLK_DIV hex (06 to 18), then Enter: ");
    for (;;) {
        char c = inbyte();
        if (c == '\r' || c == '\n') {
            if (len || overflow) break;
            continue;   /* Accept a leftover Enter from the menu command. */
        }
        if (c == '\b' || c == 127) {
            if (len && !overflow) { --len; xil_printf("\b \b"); }
        } else if (len + 1U < sizeof(line) && !overflow) {
            line[len++] = c;
            outbyte(c);
        } else {
            overflow = 1;
        }
    }
    line[len] = '\0';
    xil_printf("\r\n");
    unsigned long div = strtoul(line, &end, 16);
    if (overflow || !isxdigit((unsigned char)line[0]) || *end ||
        div < 0x06U || div > 0x18U) {
        xil_printf("Invalid divider. Enter hexadecimal 06 through 18.\r\n");
        return;
    }
    write_reg(SPI_CLK_DIV_REG, (u32)div);
    u32 actual = read_reg(SPI_CLK_DIV_REG);
    if (actual != (u32)div) {
        xil_printf("Divider readback mismatch: wrote 0x%02x, read 0x%08x.\r\n",
                   (u32)div, actual);
        return;
    }
    xil_printf("CLK_DIV = 0x%02x, SCLK = %d Hz\r\n",
               actual, (int)(SYS_CLK_HZ / (2U * (actual + 1U))));
}

static void take_samples(void)
{
    unsigned min = 255, max = 0, sum = 0, i;
    for (i = 0; i < 16; ++i) {
        u32 frame;
        if (!read_frame(&frame)) return;
        unsigned light = light_level(frame);
        if (light < min) min = light;
        if (light > max) max = light;
        sum += light;
        if (i < 15) usleep(100000);
    }
    xil_printf("16 samples: min=%d, average=%d.%04d, max=%d\r\n",
               (int)min, (int)(sum / 16U), (int)((sum % 16U) * 625U), (int)max);
}

int main(void)
{
    init_platform();
    u32 rev = read_reg(FPGA_REV_REG);
    xil_printf("\r\nFPGA revision = 0x%08x\r\n", rev);
    if (rev != EXPECTED_REV) {
        xil_printf("Expected 0x52000006. Check the XSA, bitstream, and base address.\r\n");
        cleanup_platform();
        return 1;
    }
    write_reg(SPI_CTRL_REG, 0U);
    write_reg(SPI_CLK_DIV_REG, 0x18U);  /* 50 MHz / (2 * 25) = 1 MHz */
    show_menu();
    while (1) {
        u32 frame;
        char key;
        xil_printf("\r\nCommand: ");
        do { key = inbyte(); } while (key == '\r' || key == '\n');
        xil_printf("%c\r\n", key);
        switch (key) {
        case '1':
            if (read_frame(&frame))
                xil_printf("RX = 0x%04x, light = %d / 255\r\n", frame, (int)light_level(frame));
            break;
        case '2': write_reg(SPI_CTRL_REG, ENABLE_BIT); xil_printf("SPI enabled.\r\n"); break;
        case '3': write_reg(SPI_CTRL_REG, 0U); xil_printf("SPI disabled.\r\n"); break;
        case '4': show_registers(); break;
        case '5': set_divider(); break;
        case '6': take_samples(); break;
        case 'h': show_menu(); break;
        case 'r': write_reg(SW_RST_REG, 1U); xil_printf("Software reset issued.\r\n"); break;
        default: xil_printf("Unknown command. Press h for help.\r\n"); break;
        }
    }
}
