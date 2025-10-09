#include <stddef.h>
#include <stdint.h>

void vabs(int32_t *array, size_t count) {
    size_t i = 0;
    if (count <= 0) return;
    if (count >= 8) {
        size_t step = 8 * (count / 8);
        for (; i + 7 < step; i += 8) {
            for (size_t j = 0; j < 8; j++) {
                array[i + j] = array[i + j] < 0 ? -array[i + j] : array[i + j];
            }
        }
    }
    for (; i < count; i++) {
        array[i] = array[i] < 0 ? -array[i] : array[i];
    }
}