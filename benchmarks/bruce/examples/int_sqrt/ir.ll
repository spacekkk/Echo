; ModuleID = 'examples/int_sqrt//ref.c'
source_filename = "examples/int_sqrt//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readnone uwtable
define dso_local i32 @int_sqrt(i32 noundef %0) local_unnamed_addr #0 {
  br label %2

2:                                                ; preds = %6, %1
  %3 = phi i32 [ %0, %1 ], [ %10, %6 ]
  %4 = phi i32 [ 0, %1 ], [ %7, %6 ]
  %5 = icmp sgt i32 %3, -1
  br i1 %5, label %6, label %11

6:                                                ; preds = %2
  %7 = add nuw nsw i32 %4, 1
  %8 = xor i32 %4, -1
  %9 = sub i32 %3, %4
  %10 = add i32 %9, %8
  br label %2, !llvm.loop !5

11:                                               ; preds = %2
  %12 = add nsw i32 %4, -1
  ret i32 %12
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
