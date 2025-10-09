#include <stdbool.h>

bool dag_src(int *arr, int size) {
    if (size <= 0) return false;
    
    int aligned_size = (size & ~7);
    int *aligned_array = arr + aligned_size;
    int count = aligned_size / 8;

    for (int i = 0; i < count; i++) {
        for (int j = 0; j < 8; j++) {
            if (arr[i * 8 + j] != 0) return false;
        }
    }

    for (int i = aligned_size; i < size; i++) {
        if (arr[i] != 0) return false;
    }

    return true;
}