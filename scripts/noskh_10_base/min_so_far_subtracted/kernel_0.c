#include <stddef.h>

void min_so_far_subtracted(int *input1, int *input2, int *output, size_t len) {
    if (len <= 0) return;

    int buffer1[256], buffer2[256];

    for (size_t i = 0; i < len; i++) {
        buffer1[i] = input1[i];
    }

    int min_value;
    if (len >= 8) {
        size_t vec_len = len & ~7;

        for (size_t i = 0; i < vec_len; i += 8) {
            for (size_t j = 0; j < 8; j++) {
                buffer2[i + j] = input2[i + j];
                if (j == 0 || buffer2[i + j] < min_value) {
                    min_value = buffer2[i + j];
                }
            }
        }

        for (size_t i = vec_len; i < len; i++) {
            buffer2[i] = input2[i];
            if (buffer2[i] < min_value) {
                min_value = buffer2[i];
            }
        }
    } else {
        for (size_t i = 0; i < len; i++) {
            buffer2[i] = input2[i];
            if (i == 0 || buffer2[i] < min_value) {
                min_value = buffer2[i];
            }
        }
    }

    if (len >= 8) {
        size_t vec_len = len & ~7;
        for (size_t i = 0; i < vec_len; i += 8) {
            for (size_t j = 0; j < 8; j++) {
                if (buffer2[i + j] < buffer1[i + j]) {
                    buffer1[i + j] = buffer2[i + j];
                }
            }
        }

        for (size_t i = vec_len; i < len; i++) {
            if (buffer2[i] < buffer1[i]) {
                buffer1[i] = buffer2[i];
            }
        }
    } else {
        for (size_t i = 0; i < len; i++) {
            if (buffer2[i] < buffer1[i]) {
                buffer1[i] = buffer2[i];
            }
        }
    }

    if (len >= 8) {
        size_t vec_len = len & ~7;
        for (size_t i = 0; i < vec_len; i += 8) {
            for (size_t j = 0; j < 8; j++) {
                output[i + j] = buffer1[i + j] - buffer2[i + j];
            }
        }

        for (size_t i = vec_len; i < len; i++) {
            output[i] = buffer1[i] - buffer2[i];
        }
    } else {
        for (size_t i = 0; i < len; i++) {
            output[i] = buffer1[i] - buffer2[i];
        }
    }
}