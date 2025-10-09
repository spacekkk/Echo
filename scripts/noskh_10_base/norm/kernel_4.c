void norm(float *arr, int size) {
    if (size <= 0) return;
    
    float sum = 0.0f;
    int i, rest;

    int chunks = size / 8;
    for (i = 0; i < chunks * 8; i += 8) {
        sum += arr[i] + arr[i+1] + arr[i+2] + arr[i+3] + arr[i+4] + arr[i+5] + arr[i+6] + arr[i+7];
    }

    rest = size % 8;
    for (int j = i; j < i + rest; j++) {
        sum += arr[j];
    }

    if (sum <= 0.0f) return;

    int quartets = size / 4;
    float sum_reciprocal = 1.0f / sum;
    
    for (i = 0; i < quartets * 4; i += 4) {
        arr[i] /= sum;
        arr[i+1] /= sum;
        arr[i+2] /= sum;
        arr[i+3] /= sum;
    }

    rest = size % 4;
    for (int j = i; j < i + rest; j++) {
        arr[j] /= sum;
    }
}