#include <stdint.h>

int dag_src(const int *input_array, int *output_array, int length) {
    if (length <= 0) return 0;

    int blocks = (length + 7) / 8;
    uint64_t mask = 0;
    int processed_elements = 0;

    for (int block = 0; block < blocks; ++block) {
        int i = block * 8;

        for (int j = 0; j < 8 && i + j < length; ++j) {
            if (input_array[i + j] != 0) {
                mask |= 1ull << j;
            }
        }

        if ((mask & (mask - 1)) == 0) {
            output_array[processed_elements++] = i;
        }
    }

    return processed_elements;
}