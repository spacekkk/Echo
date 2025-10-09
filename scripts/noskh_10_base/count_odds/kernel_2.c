int count_odds(int* array, int length) {
    int count = 0;
    if (length <= 0) {
        return 0;
    }

    int aligned_length = (length & ~7);
    int total_chunks = aligned_length / 8;

    for (int i = 0; i < total_chunks; i++) {
        int* chunk = array + (i * 8);
        for (int j = 0; j < 8; j++) {
            int num = chunk[j];
            count += (num % 2 != 0) ? 1 : 0;
        }
    }

    for (int i = aligned_length; i < length; i++) {
        int num = array[i];
        count += (num % 2 != 0) ? 1 : 0;
    }

    return count;
}