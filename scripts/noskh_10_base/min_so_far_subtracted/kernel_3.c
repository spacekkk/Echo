#include <stddef.h>

void min_so_far_subtracted(const int *input1, const int *input2, int *result, size_t length) {
    size_t i;
    int temp1[length];
    for (i = 0; i < length; i++) {
        temp1[i] = 1;
    }
    
    for (i = 0; i < length; i++) {
        temp1[i] = input1[i] < temp1[i] ? input1[i] : temp1[i];
    }
    
    for (i = 0; i < length; i++) {
        result[i] = temp1[i] - input2[i];
    }
}