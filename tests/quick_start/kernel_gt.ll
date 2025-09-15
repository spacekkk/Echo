define dso_local i32 @a_pow_n(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = call i32 @llvm.smax.i32(i32 %1, i32 0)
  br label %4

4:                                                ; preds = %9, %2
  %5 = phi i32 [ 1, %2 ], [ %10, %9 ]
  %6 = phi i32 [ 0, %2 ], [ %11, %9 ]
  %7 = icmp eq i32 %6, %3
  br i1 %7, label %8, label %9

8:                                                ; preds = %4
  ret i32 %5

9:                                                ; preds = %4
  %10 = mul nsw i32 %5, %0
  %11 = add nuw i32 %6, 1
  br label %4
}

declare i32 @llvm.smax.i32(i32, i32)