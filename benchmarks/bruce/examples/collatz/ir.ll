; ModuleID = 'examples/collatz//ref.c'
source_filename = "examples/collatz//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readnone uwtable
define dso_local i32 @collatz(i32 noundef %0) local_unnamed_addr #0 {
  br label %2

2:                                                ; preds = %6, %1
  %3 = phi i32 [ %0, %1 ], [ %13, %6 ]
  %4 = phi i32 [ 0, %1 ], [ %7, %6 ]
  %5 = icmp sgt i32 %3, 1
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = add nuw nsw i32 %4, 1
  %8 = and i32 %3, 1
  %9 = icmp eq i32 %8, 0
  %10 = lshr i32 %3, 1
  %11 = mul nsw i32 %3, 3
  %12 = add nsw i32 %11, 1
  %13 = select i1 %9, i32 %10, i32 %12
  br label %2, !llvm.loop !5

14:                                               ; preds = %2
  ret i32 %4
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
