void sum_of_positives(int* a, int* b, int* result, int count) {
    if (count <= 0) return;
    for (int i = 0, j = 0; i < count; i++) {
        if (a[i] > 0) {
            int ai = a[i];
            int bi = b[i];
            int min = ai < bi ? ai : bi;
            result[j++] = ai + min;
        }
    }
}