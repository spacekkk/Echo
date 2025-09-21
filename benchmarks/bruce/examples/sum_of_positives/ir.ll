; ModuleID = 'examples/sum_of_positives//ref.c'
source_filename = "examples/sum_of_positives//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize uwtable
define dso_local void @sum_of_positives(i32* nocapture noundef readonly %0, i32* nocapture noundef readonly %1, i32* nocapture noundef writeonly %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = call i32 @llvm.smax.i32(i32 %3, i32 0)
  %6 = zext i32 %5 to i64
  br label %7

7:                                                ; preds = %25, %4
  %8 = phi i64 [ %27, %25 ], [ 0, %4 ]
  %9 = phi i32 [ %26, %25 ], [ 0, %4 ]
  %10 = icmp eq i64 %8, %6
  br i1 %10, label %11, label %12

11:                                               ; preds = %7
  ret void

12:                                               ; preds = %7
  %13 = getelementptr inbounds i32, i32* %0, i64 %8
  %14 = load i32, i32* %13, align 4, !tbaa !5
  %15 = icmp sgt i32 %14, 0
  br i1 %15, label %16, label %25

16:                                               ; preds = %12
  %17 = getelementptr inbounds i32, i32* %1, i64 %8
  %18 = load i32, i32* %17, align 4, !tbaa !5
  %19 = icmp sgt i32 %14, %18
  %20 = select i1 %19, i32 %14, i32 %18
  %21 = add nuw nsw i32 %20, %14
  %22 = sext i32 %9 to i64
  %23 = getelementptr inbounds i32, i32* %2, i64 %22
  store i32 %21, i32* %23, align 4, !tbaa !5
  %24 = add nsw i32 %9, 1
  br label %25

25:                                               ; preds = %12, %16
  %26 = phi i32 [ %24, %16 ], [ %9, %12 ]
  %27 = add nuw nsw i64 %8, 1
  br label %7, !llvm.loop !9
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
