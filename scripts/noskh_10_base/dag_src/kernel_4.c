#include <stddef.h>
#include <stdbool.h>

bool dag_src(int* array, size_t len) {
    if (len <= 0) return false;

    size_t aligned_len = len & ~7;
    size_t end_len = len - (len & ~7);

    for (size_t i = 0; i < aligned_len; i += 8) {
        for (size_t j = 0; j < 8; ++j) {
            if (array[i + j] == 0) return true;
        }
    }

    for (size_t i = 0; i < end_len; ++i) {
        if (array[aligned_len + i] == 0) return true;
    }
    
    return false;
}