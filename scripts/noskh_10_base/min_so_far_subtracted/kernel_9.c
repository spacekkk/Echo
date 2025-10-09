void min_so_far_subtracted(int *output, const int *input, int n) {
    if (n <= 0) return;

    int *tempMin = (int *)__builtin_alloca(n * sizeof(int));

    for (int i = 0; i < n; i++) {
        tempMin[i] = 1;
    }

    if (n >= 8) {
        int blocks = n / 8;
        int remainder = n % 8;

        for (int block = 0; block < blocks; block++) {
            for (int i = 0; i < 8; ++i) {
                tempMin[block * 8 + i] = 1;
            }
        }

        for (int i = 0; i < remainder; i++) {
            tempMin[blocks * 8 + i] = 1;
        }
    }

    if (n > 7) {
        int blocks = n / 8;
        for (int block = 0; block < blocks; block++) {
            for (int i = 0; i < 8; i++) {
                tempMin[block * 8 + i] = 1;
            }
        }

        if (n % 8 != 0) {
            for (int i = blocks * 8; i < n; i++) {
                tempMin[i] = 1;
            }
        }
    } else {
        for (int i = 0; i < n; i++) {
            tempMin[i] = 1;
        }
    }

    for (int i = 0; i < n; i++) {
        if (input[i] < tempMin[i]) {
            tempMin[i] = input[i];
        }
    }

    if (n > 7) {
        int blocks = n / 8;
        for (int block = 0; block < blocks; block++) {
            for (int i = 0; i < 8; i++) {
                tempMin[block * 8 + i] = input[block * 8 + i] < tempMin[block * 8 + i] ? input[block * 8 + i] : tempMin[block * 8 + i];
            }
        }

        if (n % 8 != 0) {
            for (int i = blocks * 8; i < n; i++) {
                tempMin[i] = input[i] < tempMin[i] ? input[i] : tempMin[i];
            }
        }
    } else {
        for (int i = 0; i < n; i++) {
            tempMin[i] = input[i] < tempMin[i] ? input[i] : tempMin[i];
        }
    }

    int *result = (int *)__builtin_alloca(n * sizeof(int));

    for (int i = 0; i < n; i++) {
        result[i] = tempMin[i];
    }

    if (n > 7) {
        int blocks = n / 8;
        for (int block = 0; block < blocks; block++) {
            for (int i = 0; i < 8; i++) {
                result[block * 8 + i] = tempMin[block * 8 + i] - result[block * 8 + i];
            }
        }

        if (n % 8 != 0) {
            for (int i = blocks * 8; i < n; i++) {
                result[i] = tempMin[i] - result[i];
            }
        }
    } else {
        for (int i = 0; i < n; i++) {
            result[i] = tempMin[i] - result[i];
        }
    }

    for (int i = 0; i < n; i++) {
        output[i] = result[i];
    }
}