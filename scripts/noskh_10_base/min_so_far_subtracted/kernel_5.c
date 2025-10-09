#include <stddef.h>

void min_so_far_subtracted(const int *input, const int *min_so_far, int *output, size_t size) {
    int buffer1[128];
    int buffer2[128];

    if (size <= 0) return;
    
    size_t blocks = size / 8;
    size_t remaining = size % 8;
    
    for (size_t i = 0; i < blocks * 8; i += 8) {
        buffer1[i]     = input[i];
        buffer1[i + 1] = input[i + 1];
        buffer1[i + 2] = input[i + 2];
        buffer1[i + 3] = input[i + 3];
        buffer1[i + 4] = input[i + 4];
        buffer1[i + 5] = input[i + 5];
        buffer1[i + 6] = input[i + 6];
        buffer1[i + 7] = input[i + 7];
    }

    for (size_t i = blocks * 8; i < size; ++i) {
        buffer1[i] = input[i];
    }

    for (size_t i = 0; i < blocks * 8; i += 8) {
        buffer2[i]     = buffer1[i]     < min_so_far[i]     ? buffer1[i]     : min_so_far[i];
        buffer2[i + 1] = buffer1[i + 1] < min_so_far[i + 1] ? buffer1[i + 1] : min_so_far[i + 1];
        buffer2[i + 2] = buffer1[i + 2] < min_so_far[i + 2] ? buffer1[i + 2] : min_so_far[i + 2];
        buffer2[i + 3] = buffer1[i + 3] < min_so_far[i + 3] ? buffer1[i + 3] : min_so_far[i + 3];
        buffer2[i + 4] = buffer1[i + 4] < min_so_far[i + 4] ? buffer1[i + 4] : min_so_far[i + 4];
        buffer2[i + 5] = buffer1[i + 5] < min_so_far[i + 5] ? buffer1[i + 5] : min_so_far[i + 5];
        buffer2[i + 6] = buffer1[i + 6] < min_so_far[i + 6] ? buffer1[i + 6] : min_so_far[i + 6];
        buffer2[i + 7] = buffer1[i + 7] < min_so_far[i + 7] ? buffer1[i + 7] : min_so_far[i + 7];
    }

    for (size_t i = blocks * 8; i < size; ++i) {
        buffer2[i] = buffer1[i] < min_so_far[i] ? buffer1[i] : min_so_far[i];
    }

    for (size_t i = 0; i < blocks * 8; i += 8) {
        output[i]     = buffer1[i]     - buffer2[i];
        output[i + 1] = buffer1[i + 1] - buffer2[i + 1];
        output[i + 2] = buffer1[i + 2] - buffer2[i + 2];
        output[i + 3] = buffer1[i + 3] - buffer2[i + 3];
        output[i + 4] = buffer1[i + 4] - buffer2[i + 4];
        output[i + 5] = buffer1[i + 5] - buffer2[i + 5];
        output[i + 6] = buffer1[i + 6] - buffer2[i + 6];
        output[i + 7] = buffer1[i + 7] - buffer2[i + 7];
    }

    for (size_t i = blocks * 8; i < size; ++i) {
        output[i] = buffer1[i] - buffer2[i];
    }
}