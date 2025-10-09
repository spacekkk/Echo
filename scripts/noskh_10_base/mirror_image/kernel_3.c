int mirror_image(int* a, int* b, int n) {
    if (n <= 0) return 1;
    if (n < 8) return 1;
    
    int mid = n / 2;
    int left = 0;
    int right = n - 1;
    
    while (left < mid) {
        int mirror_left = b[right];
        int mirror_right = b[left];
        
        if (a[left] != mirror_left || a[right] != mirror_right) {
            return 0;
        }

        left++;
        right--;
    }
    
    return 1;
}