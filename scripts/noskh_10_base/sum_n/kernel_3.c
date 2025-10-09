int sum_n(int n) {
    if (n <= 0) return 0;
    int temp1 = (n - 1) * (n - 2); 
    int temp2 = (n - 1) * (n - 1);
    int temp3 = temp1 / 2; 
    return n + temp2 - temp3; 
}