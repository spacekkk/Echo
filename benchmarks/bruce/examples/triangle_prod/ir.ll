; ModuleID = 'examples/triangle_prod//ref.c'
source_filename = "examples/triangle_prod//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readnone uwtable
define dso_local i32 @triangle_prod(i32 noundef %0) local_unnamed_addr #0 {
  br label %2

2:                                                ; preds = %11, %1
  %3 = phi i32 [ 1, %1 ], [ %8, %11 ]
  %4 = phi i32 [ 1, %1 ], [ %12, %11 ]
  %5 = icmp slt i32 %4, %0
  br i1 %5, label %7, label %6

6:                                                ; preds = %2
  ret i32 %3

7:                                                ; preds = %2, %13
  %8 = phi i32 [ %14, %13 ], [ %3, %2 ]
  %9 = phi i32 [ %15, %13 ], [ 1, %2 ]
  %10 = icmp eq i32 %9, %4
  br i1 %10, label %11, label %13

11:                                               ; preds = %7
  %12 = add nuw nsw i32 %4, 1
  br label %2, !llvm.loop !5

13:                                               ; preds = %7
  %14 = mul nsw i32 %9, %8
  %15 = add nuw i32 %9, 1
  br label %7, !llvm.loop !7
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
!7 = distinct !{!7, !6}
