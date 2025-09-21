; ModuleID = 'examples/matmul_sca//ref.c'
source_filename = "examples/matmul_sca//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize uwtable
define dso_local void @matmul_sca(i32* nocapture noundef readonly %0, i32* nocapture noundef writeonly %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 {
  %6 = call i32 @llvm.smax.i32(i32 %4, i32 0)
  %7 = sext i32 %4 to i64
  %8 = call i32 @llvm.smax.i32(i32 %3, i32 0)
  %9 = zext i32 %8 to i64
  %10 = zext i32 %6 to i64
  br label %11

11:                                               ; preds = %20, %5
  %12 = phi i64 [ %21, %20 ], [ 0, %5 ]
  %13 = icmp eq i64 %12, %9
  br i1 %13, label %16, label %14

14:                                               ; preds = %11
  %15 = mul nsw i64 %12, %7
  br label %17

16:                                               ; preds = %11
  ret void

17:                                               ; preds = %14, %22
  %18 = phi i64 [ 0, %14 ], [ %28, %22 ]
  %19 = icmp eq i64 %18, %10
  br i1 %19, label %20, label %22

20:                                               ; preds = %17
  %21 = add nuw nsw i64 %12, 1
  br label %11, !llvm.loop !5

22:                                               ; preds = %17
  %23 = add nsw i64 %18, %15
  %24 = getelementptr inbounds i32, i32* %0, i64 %23
  %25 = load i32, i32* %24, align 4, !tbaa !7
  %26 = mul nsw i32 %25, %2
  %27 = getelementptr inbounds i32, i32* %1, i64 %23
  store i32 %26, i32* %27, align 4, !tbaa !7
  %28 = add nuw nsw i64 %18, 1
  br label %17, !llvm.loop !11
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
!5 = distinct !{!5, !6}
!6 = !{!"llvm.loop.mustprogress"}
!7 = !{!8, !8, i64 0}
!8 = !{!"int", !9, i64 0}
!9 = !{!"omnipotent char", !10, i64 0}
!10 = !{!"Simple C/C++ TBAA"}
!11 = distinct !{!11, !6}
