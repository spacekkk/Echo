#include <stddef.h>

void min_so_far_subtracted(const int *nums1, const int *nums2, int *output, size_t length) {
    for (size_t i = 0; i < length; i++) {
        int min_val = nums1[i];
        for (size_t j = i + 1; j < length; j++) {
            if (nums1[j] < min_val) {
                min_val = nums1[j];
            }
        }
        output[i] = nums2[i] - min_val;
    }
}