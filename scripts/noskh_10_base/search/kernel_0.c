#include <stdint.h>

int32_t search(int32_t* array, int32_t length, int32_t target) {
    int32_t result = -1;
    if (length <= 0) {
        return -1;
    }
    if (length == 1) {
        return array[0] == target ? 0 : -1;
    }
    
    for (int32_t i = 0; i <= length - 2; i += 2) {
        if (result == -1 && array[i] == target) {
            result = i;
        }
        if (array[i + 1] == target) {
            return i + 1;
        }
    }
    
    if (result == -1 && (length % 2) == 1 && array[length - 1] == target) {
        result = length - 1;
    }
    
    return result;
}