#include <stddef.h>
#include <stdint.h>

unsigned int even_after_div_three(const unsigned int *arr, size_t length) {
    unsigned int count = 0;
    size_t i = 0;

    while (i < length) {
        if ((arr[i] % 3) == 0 && ((arr[i] / 3) % 2) == 0) {
            count++;
        }
        i++;
    }

    return count;
}