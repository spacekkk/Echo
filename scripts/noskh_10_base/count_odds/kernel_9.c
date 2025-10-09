int count_odds(int *arr, int length) {
    int count = 0;
    if (length <= 0) return 0;

    int i = 0;
    for (; i <= length - 8; i += 8) {
        for (int j = 0; j < 8; j++) {
            if (arr[i + j] % 2 != 0) {
                count++;
            }
        }
    }

    for (; i < length; i++) {
        if (arr[i] % 2 != 0) {
            count++;
        }
    }

    return count;
}