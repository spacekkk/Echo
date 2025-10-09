void vrecip(float *arr, int length) {
    if (length <= 0) return;
    int idx = 0;
    if (length >= 4) {
        int loopCount = length / 4;
        int remainder = loopCount % 2;
        loopCount /= 2;
        for (int i = 0; i < loopCount; ++i) {
            for (int j = 0; j < 2; ++j) {
                arr[idx] = 1.0f / arr[idx];
                arr[idx + 1] = 1.0f / arr[idx + 1];
                arr[idx + 2] = 1.0f / arr[idx + 2];
                arr[idx + 3] = 1.0f / arr[idx + 3];
                idx += 4;
            }
        }
        if (remainder) {
            arr[idx] = 1.0f / arr[idx];
            arr[idx + 1] = 1.0f / arr[idx + 1];
            arr[idx + 2] = 1.0f / arr[idx + 2];
            arr[idx + 3] = 1.0f / arr[idx + 3];
            idx += 4;
        }
    }
    while (idx < length) {
        arr[idx] = 1.0f / arr[idx];
        ++idx;
    }
}