; ModuleID = 'examples/fir//ref.c'
source_filename = "examples/fir//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize uwtable
define dso_local void @fir(i32* nocapture noundef readonly %0, i32* nocapture noundef %1, i32* nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = sext i32 %3 to i64
  %6 = call i32 @llvm.smax.i32(i32 %3, i32 -1)
  %7 = add nsw i32 %6, 1
  %8 = call i32 @llvm.smax.i32(i32 %3, i32 0)
  %9 = zext i32 %8 to i64
  %10 = zext i32 %7 to i64
  br label %11

11:                                               ; preds = %21, %4
  %12 = phi i64 [ %22, %21 ], [ 0, %4 ]
  %13 = icmp eq i64 %12, %9
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  ret void

15:                                               ; preds = %11
  %16 = getelementptr inbounds i32, i32* %1, i64 %12
  store i32 0, i32* %16, align 4, !tbaa !5
  br label %17

17:                                               ; preds = %23, %15
  %18 = phi i32 [ %30, %23 ], [ 0, %15 ]
  %19 = phi i64 [ %31, %23 ], [ 0, %15 ]
  %20 = icmp eq i64 %19, %10
  br i1 %20, label %21, label %23

21:                                               ; preds = %17
  %22 = add nuw nsw i64 %12, 1
  br label %11, !llvm.loop !9

23:                                               ; preds = %17
  %24 = getelementptr inbounds i32, i32* %2, i64 %19
  %25 = load i32, i32* %24, align 4, !tbaa !5
  %26 = sub nsw i64 %5, %19
  %27 = getelementptr inbounds i32, i32* %0, i64 %26
  %28 = load i32, i32* %27, align 4, !tbaa !5
  %29 = mul nsw i32 %28, %25
  %30 = add nsw i32 %18, %29
  store i32 %30, i32* %16, align 4, !tbaa !5
  %31 = add nuw nsw i64 %19, 1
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
!5 = !{!6, !6, i64 0}
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = distinct !{!11, !10}
