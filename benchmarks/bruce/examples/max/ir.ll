; ModuleID = 'examples/max//ref.c'
source_filename = "examples/max//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readonly uwtable
define dso_local i32 @max(i32* nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = call i32 @llvm.smax.i32(i32 %1, i32 0)
  %4 = zext i32 %3 to i64
  br label %5

5:                                                ; preds = %11, %2
  %6 = phi i64 [ %18, %11 ], [ 0, %2 ]
  %7 = phi i32 [ %16, %11 ], [ -1, %2 ]
  %8 = phi i32 [ %17, %11 ], [ -2147483648, %2 ]
  %9 = icmp eq i64 %6, %4
  br i1 %9, label %10, label %11

10:                                               ; preds = %5
  ret i32 %7

11:                                               ; preds = %5
  %12 = getelementptr inbounds i32, i32* %0, i64 %6
  %13 = load i32, i32* %12, align 4, !tbaa !5
  %14 = icmp sgt i32 %13, %8
  %15 = trunc i64 %6 to i32
  %16 = select i1 %14, i32 %15, i32 %7
  %17 = select i1 %14, i32 %13, i32 %8
  %18 = add nuw nsw i64 %6, 1
  br label %5, !llvm.loop !9
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare i32 @llvm.smax.i32(i32, i32) #1


!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
!5 = !{!6, !6, i64 0}
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
