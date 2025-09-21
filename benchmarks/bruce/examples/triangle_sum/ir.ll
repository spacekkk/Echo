; ModuleID = 'examples/triangle_sum//ref.c'
source_filename = "examples/triangle_sum//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readnone uwtable
define dso_local i32 @triangle_sum(i32 noundef %0) local_unnamed_addr #0 {
  br label %2

2:                                                ; preds = %8, %1
  %3 = phi i32 [ %18, %8 ], [ -1, %1 ]
  %4 = phi i33 [ %17, %8 ], [ 0, %1 ]
  %5 = phi i32 [ %15, %8 ], [ 0, %1 ]
  %6 = phi i32 [ %16, %8 ], [ 1, %1 ]
  %7 = icmp slt i32 %6, %0
  br i1 %7, label %8, label %19

8:                                                ; preds = %2
  %9 = zext i32 %3 to i33
  %10 = mul i33 %4, %9
  %11 = lshr i33 %10, 1
  %12 = trunc i33 %11 to i32
  %13 = trunc i33 %4 to i32
  %14 = add i32 %5, %13
  %15 = add i32 %14, %12
  %16 = add nuw nsw i32 %6, 1
  %17 = add nuw nsw i33 %4, 1
  %18 = add nsw i32 %3, 1
  br label %2, !llvm.loop !5

19:                                               ; preds = %2
  ret i32 %5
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
