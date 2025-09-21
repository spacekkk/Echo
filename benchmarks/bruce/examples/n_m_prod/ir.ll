; ModuleID = 'examples/n_m_prod//ref.c'
source_filename = "examples/n_m_prod//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readnone uwtable
define dso_local i32 @n_m_prod(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 {
  br label %3

3:                                                ; preds = %8, %2
  %4 = phi i32 [ 1, %2 ], [ %9, %8 ]
  %5 = phi i32 [ %0, %2 ], [ %10, %8 ]
  %6 = icmp slt i32 %5, %1
  br i1 %6, label %8, label %7

7:                                                ; preds = %3
  ret i32 %4

8:                                                ; preds = %3
  %9 = mul nsw i32 %5, %4
  %10 = add nsw i32 %5, 1
  br label %3, !llvm.loop !5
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
