int count_odds(int *array, int count) {
    int odd_count = 0;
    if (count <= 0) {
        return 0;
    }
    int limit = count >= 8 ? count & ~7 : 0;
    for (int i = 0; i < limit; i += 8) {
        for (int j = 0; j < 8; ++j) {
            odd_count += (array[i + j] & 1);
        }
    }
    for (int i = limit; i < count; ++i) {
        odd_count += (array[i] & 1);
    }
    return odd_count;
}