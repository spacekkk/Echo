#include <stddef.h>

void norm(float* array, float* result, size_t size) {
    if (size <= 0) return;

    float sum = 0.0f;
    size_t head = size & ~7;
    size_t tail = size & 7;

    for (size_t i = 0; i < head; i += 8) {
        sum += array[i] + array[i + 1] + array[i + 2] + array[i + 3] +
               array[i + 4] + array[i + 5] + array[i + 6] + array[i + 7];
    }

    for (size_t i = head; i < head + tail; ++i) {
        sum += array[i];
    }

    if (sum == 0.0f) return;

    float inverse_sum = 1.0f / sum;

    size_t aligned_size = (size & ~3);
    for (size_t i = 0; i < aligned_size; i += 4) {
        result[i] = array[i] * inverse_sum;
        result[i + 1] = array[i + 1] * inverse_sum;
        result[i + 2] = array[i + 2] * inverse_sum;
        result[i + 3] = array[i + 3] * inverse_sum;
    }

    for (size_t i = aligned_size; i < size; ++i) {
        result[i] = array[i] * inverse_sum;
    }
}