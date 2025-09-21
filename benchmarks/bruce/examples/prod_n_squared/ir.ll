; ModuleID = 'examples/prod_n_squared//ref.c'
source_filename = "examples/prod_n_squared//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readnone uwtable
define dso_local i32 @prod_n_squared(i32 noundef %0) local_unnamed_addr #0 {
  br label %2

2:                                                ; preds = %7, %1
  %3 = phi i32 [ 1, %1 ], [ %9, %7 ]
  %4 = phi i32 [ 1, %1 ], [ %10, %7 ]
  %5 = icmp slt i32 %4, %0
  br i1 %5, label %7, label %6

6:                                                ; preds = %2
  ret i32 %3

7:                                                ; preds = %2
  %8 = mul nsw i32 %4, %3
  %9 = mul nsw i32 %8, %4
  %10 = add nuw nsw i32 %4, 1
  br label %2, !llvm.loop !5
}


!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
!5 = distinct !{!5, !6}
!6 = !{!"llvm.loop.mustprogress"}
