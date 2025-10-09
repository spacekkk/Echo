void matadd(int *result, const int *a, const int *b, int width, int height) {
    if (width <= 0 || height <= 0)
        return;

    for (int row = 0; row < height; ++row) {
        for (int col = 0; col < width; ++col) {
            result[row * width + col] = a[row * width + col] + b[row * width + col];
        }
    }
}