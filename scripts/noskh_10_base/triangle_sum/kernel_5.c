unsigned triangle_sum(unsigned n) {
    unsigned sum = 0;
    if (n < 2) return sum;
    unsigned n_mod = n - 2;
    if (n_mod < 8) {
        unsigned row = 1;
        for (unsigned i = 0; i < n_mod; i++) {
            sum += row;
            row++;
        }
        return sum;
    }
    unsigned start_row = n & ~7;
    unsigned end_row = n - 1;
    unsigned rows_sum = start_row * (start_row + 1) / 2;
    unsigned additional_sum = 0;
    
    for (unsigned i = start_row; i <= end_row; i++) {
        additional_sum += i;
    }

    unsigned sum1 = rows_sum + additional_sum;
    unsigned mid_sum = sum1 / (n - start_row - 1);
    unsigned final_sum = mid_sum + sum1;

    return final_sum;
}