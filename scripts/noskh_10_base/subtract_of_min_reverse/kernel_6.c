void subtract_of_min_reverse(const int *a, const int *b, int *c, int n) {
    if (n <= 0) return;

    int min_value, temp_a, temp_b;
    int ia = n - 1;
    int ib = n - 1;

    while (ia >= 0) {
        min_value = b[ib];
        temp_a = a[ia];
        
        if (a[ia] < min_value)
            min_value = a[ia];
        
        c[ia] = temp_a - min_value;
        
        ia--;
        ib--;
    }
}