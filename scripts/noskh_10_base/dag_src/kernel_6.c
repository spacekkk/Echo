#include <stdbool.h>
#include <stdint.h>

bool dag_src(uint32_t *arr, int n) {
    if (n <= 0)
        return false;

    int chunk_count = n / 8;
    int remainder = n % 8;

    for (int chunk = 0; chunk < chunk_count; chunk++) {
        for (int i = 0; i < 8; i++) {
            if (arr[chunk * 8 + i] == 0)
                return false;
        }
    }

    for (int i = 0; i < remainder; i++) {
        if (arr[chunk_count * 8 + i] == 0)
            return false;
    }

    return true;
}