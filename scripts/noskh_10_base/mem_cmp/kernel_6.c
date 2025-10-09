int mem_cmp(const unsigned char* ptr1, const unsigned char* ptr2, int num) {
    if (num <= 0) return 0;

    int i = 0;
    int result = 0;

    while (i < num) {
        result = ptr1[i] - ptr2[i];
        if (result != 0) return result;
        i++;
    }

    return result;
}