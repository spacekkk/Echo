#include <stdint.h>
#include <limits.h>

int max(int *arr, int size) {
    if (size <= 0) return -1;

    int max_value = INT_MIN;
    int max_index = -1;
    
    int i;
    for (i = 0; i <= size - 4; i += 4) {
        if (arr[i] > max_value) {
            max_value = arr[i];
            max_index = i;
        }
        if (arr[i+1] > max_value) {
            max_value = arr[i+1];
            max_index = i + 1;
        }
        if (arr[i+2] > max_value) {
            max_value = arr[i+2];
            max_index = i + 2;
        }
        if (arr[i+3] > max_value) {
            max_value = arr[i+3];
            max_index = i + 3;
        }
    }
    
    int remaining = size % 4;
    while (remaining > 0) {
        if (arr[i] > max_value) {
            max_value = arr[i];
            max_index = i;
        }
        i++;
        remaining--;
    }
    
    return max_index;
}