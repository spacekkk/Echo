int even_after_div_three(int *arr, int end, int start) {
    int count = 0;
    if (start >= end) {
        return 0;
    }
    long len = end - start;
    if (len >= 8) {
        for (int i = start; i < end; i++) {
            int num = arr[i];
            int div3 = ((long long)num * 1431655766) >> 32;
            int is_even = ((num - 3 * div3) & 1) == 0;
            count += is_even;
        }
    } else {
        for (int i = start; i < end; i++) {
            long num = (long) arr[i];
            long div3 = (num * 1431655766) >> 32;
            int is_even = ((int)(num - div3 * 3) & 1) == 0;
            count += is_even;
        }
    }
    return count;
}