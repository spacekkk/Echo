#include <stdint.h>

void func0(void) {
    *(volatile uint64_t *)0x18;
    __builtin_trap();
}
