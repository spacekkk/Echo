void fourth_in_place(int* array, int len) {
    if (len <= 0) return;
    
    int i;
    for (i = 0; i + 8 <= len; i += 8) {
        for (int j = 0; j < 4; j++) {
            unsigned long long a = array[i + 2 * j];
            unsigned long long b = array[i + 2 * j + 1];
            unsigned long long a2 = a * a;
            unsigned long long b2 = b * b;
            array[i + 2 * j] = a2 * a2;
            array[i + 2 * j + 1] = b2 * b2;
        }
    }
    
    for (; i < len; i++) {
        unsigned long long val = array[i];
        array[i] = val * val * val * val;
    }
}