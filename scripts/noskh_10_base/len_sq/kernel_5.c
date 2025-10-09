float len_sq(const float *arr, int n) {
    if (n <= 0) {
        return 0.0f;
    }
    
    float sum = 0.0f;
    int i = 0;
    int main_loop_count = n / 4;

    for (; i < main_loop_count * 4; i += 4) {
        float temp1 = arr[i];
        float temp2 = arr[i + 1];
        float temp3 = arr[i + 2];
        float temp4 = arr[i + 3];
        
        sum += temp1 * temp1;
        sum += temp2 * temp2;
        sum += temp3 * temp3;
        sum += temp4 * temp4;
    }

    for (; i < n; i++) {
        float temp = arr[i];
        sum += temp * temp;
    }

    return sum;
}