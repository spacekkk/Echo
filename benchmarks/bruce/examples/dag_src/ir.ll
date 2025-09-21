; ModuleID = 'examples/dag_src//ref.c'
source_filename = "examples/dag_src//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize uwtable
define dso_local void @dag_src(i32* nocapture noundef readonly %0, i32* nocapture noundef writeonly %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = sext i32 %2 to i64
  %5 = call i32 @llvm.smax.i32(i32 %2, i32 0)
  %6 = zext i32 %5 to i64
  %7 = zext i32 %2 to i64
  br label %8

8:                                                ; preds = %18, %3
  %9 = phi i64 [ %20, %18 ], [ 0, %3 ]
  %10 = icmp eq i64 %9, %6
  br i1 %10, label %13, label %11

11:                                               ; preds = %8
  %12 = mul nsw i64 %9, %4
  br label %14

13:                                               ; preds = %8
  ret void

14:                                               ; preds = %11, %21
  %15 = phi i64 [ 0, %11 ], [ %27, %21 ]
  %16 = phi i32 [ 1, %11 ], [ %26, %21 ]
  %17 = icmp eq i64 %15, %7
  br i1 %17, label %18, label %21

18:                                               ; preds = %14
  %19 = getelementptr inbounds i32, i32* %1, i64 %9
  store i32 %16, i32* %19, align 4, !tbaa !5
  %20 = add nuw nsw i64 %9, 1
  br label %8, !llvm.loop !9

21:                                               ; preds = %14
  %22 = add nsw i64 %15, %12
  %23 = getelementptr inbounds i32, i32* %0, i64 %22
  %24 = load i32, i32* %23, align 4, !tbaa !5
  %25 = icmp eq i32 %24, 0
  %26 = select i1 %25, i32 %16, i32 0
  %27 = add nuw nsw i64 %15, 1
  br label %14, !llvm.loop !11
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
!11 = distinct !{!11, !10}
