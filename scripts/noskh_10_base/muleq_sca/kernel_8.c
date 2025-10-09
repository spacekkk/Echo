#include <stdint.h>

void muleq_sca(int32_t *data, int32_t scalar, int32_t size) {
    if (size <= 0) return;

    int unroll_amount = size / 8 * 8; 
    int i;

    for (i = 0; i < unroll_amount; i += 8) {
        data[i] *= scalar;
        data[i + 1] *= scalar;
        data[i + 2] *= scalar;
        data[i + 3] *= scalar;
        data[i + 4] *= scalar;
        data[i + 5] *= scalar;
        data[i + 6] *= scalar;
        data[i + 7] *= scalar;
    }

    for (; i < size; i++) {
        data[i] *= scalar;
    }
}