/* Standalone Cortex-A9 application. Requires the BSP generated from this XSA. */
#include <stdint.h>
#include <stdio.h>
#include "xil_io.h"
#include "xtime_l.h"
#include "platform.h"
#include "fir_reference.h"
#include "samples.h"

#define FIR_BASE UINT32_C(0x43C00000)
#define CONTROL 0x00U
#define STATUS 0x04U
#define INPUT_DATA 0x08U
#define OUTPUT_DATA 0x0CU
#define SAMPLE_COUNT_REG 0x10U
#define MAC_CYCLES 0x14U
#define ID_REG 0x18U
#define READY 4U
#define VALID 2U
#define POLL_LIMIT 1000000U
#define REPETITIONS 16U

static int16_t software_output[SAMPLE_COUNT];
static int16_t hardware_output[SAMPLE_COUNT];
static volatile uint32_t output_checksum;

static uint32_t reg_read(unsigned offset) { return Xil_In32(FIR_BASE + offset); }
static void reg_write(unsigned offset, uint32_t data) {
    Xil_Out32(FIR_BASE + offset, data);
}

static int wait_status(uint32_t mask) {
    for (unsigned i = 0; i < POLL_LIMIT; ++i)
        if ((reg_read(STATUS) & mask) == mask) return 0;
    return -1;
}

static int hardware_filter(const int16_t *input, int16_t *output, unsigned count) {
    reg_write(CONTROL, 1U); /* Flush history and both counters before each run. */
    if (wait_status(READY)) return -1;
    for (unsigned i = 0; i < count; ++i) {
        if (wait_status(READY)) return -1;
        reg_write(INPUT_DATA, (uint32_t)(uint16_t)input[i]);
        if (wait_status(VALID)) return -1;
        uint32_t raw = reg_read(OUTPUT_DATA) & UINT32_C(0xFFFF);
        /* Explicit conversion, avoiding an out-of-range unsigned-to-signed cast. */
        output[i] = (int16_t)(raw < 32768U ? (int32_t)raw : (int32_t)raw - 65536);
    }
    return 0;
}

static void consume_output(const int16_t *output) {
    uint32_t sum = 0;
    for (unsigned i = 0; i < SAMPLE_COUNT; ++i) sum = sum * 33U + (uint16_t)output[i];
    output_checksum = sum;
}

int main(void) {
    XTime start, finish;
    uint64_t software_ticks = 0, hardware_ticks = 0;
    unsigned mismatches = 0;
    if (init_platform() != 0) return 1;
    if (reg_read(ID_REG) != UINT32_C(0x46495210)) {
        printf("ERROR: FIR ID mismatch. Check bitstream and AXI address.\r\n");
        cleanup_platform(); return 1;
    }
    /* One warm-up/validation run; UART is outside all measured intervals. */
    fir_filter(INPUT_SAMPLES, software_output, SAMPLE_COUNT);
    if (hardware_filter(INPUT_SAMPLES, hardware_output, SAMPLE_COUNT)) {
        printf("ERROR: FPGA timeout. Capture is invalid.\r\n");
        cleanup_platform(); return 1;
    }
    for (unsigned i = 0; i < SAMPLE_COUNT; ++i)
        if (software_output[i] != hardware_output[i]) ++mismatches;
    uint32_t samples_processed = reg_read(SAMPLE_COUNT_REG);
    uint32_t cycles = reg_read(MAC_CYCLES);
    if (mismatches || samples_processed != SAMPLE_COUNT || cycles != 16U*SAMPLE_COUNT) {
        printf("ERROR: validation failed: mismatches=%u count=%lu cycles=%lu\r\n",
               mismatches, (unsigned long)samples_processed, (unsigned long)cycles);
        cleanup_platform(); return 1;
    }
    for (unsigned r = 0; r < REPETITIONS; ++r) {
        XTime_GetTime(&start);
        fir_filter(INPUT_SAMPLES, software_output, SAMPLE_COUNT);
        XTime_GetTime(&finish);
        software_ticks += finish - start;
        consume_output(software_output);

        XTime_GetTime(&start);
        int failed = hardware_filter(INPUT_SAMPLES, hardware_output, SAMPLE_COUNT);
        XTime_GetTime(&finish);
        if (failed) {
            printf("ERROR: FPGA timeout during timing.\r\n");
            cleanup_platform(); return 1;
        }
        hardware_ticks += finish - start;
        consume_output(hardware_output);
    }
    /* Check the actual array being exported, after the last timed run. */
    for (unsigned i = 0; i < SAMPLE_COUNT; ++i) {
        if (software_output[i] != hardware_output[i]) {
            printf("ERROR: final output differs at sample %u.\r\n", i);
            cleanup_platform(); return 1;
        }
    }
    printf("# source=fpga\r\n# sample_rate_hz=48000\r\n");
    printf("# pl_clock_hz=100000000\r\n# filter_id=0x46495210\r\n");
    printf("# sample_count=%u\r\n# mac_cycles=%lu\r\n", SAMPLE_COUNT, (unsigned long)cycles);
    printf("# timer_frequency_hz=%llu\r\n", (unsigned long long)COUNTS_PER_SECOND);
    printf("# repetitions=%u\r\n", REPETITIONS);
    printf("# software_total_ticks=%llu\r\n", (unsigned long long)software_ticks);
    printf("# hardware_total_ticks=%llu\r\n", (unsigned long long)hardware_ticks);
    printf("# mismatch_count=0\r\n");
    printf("sample_index,input,output_fpga,output_c\r\n");
    for (unsigned i = 0; i < SAMPLE_COUNT; ++i)
        printf("%u,%d,%d,%d\r\n", i, (int)INPUT_SAMPLES[i],
               (int)hardware_output[i], (int)software_output[i]);
    printf("# end_capture=1\r\n");
    fflush(stdout);
    cleanup_platform();
    return 0;
}
