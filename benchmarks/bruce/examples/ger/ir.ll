; ModuleID = 'examples/ger//ref.c'
source_filename = "examples/ger//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree nosync nounwind optsize uwtable
define dso_local void @ger(i32 noundef %0, i32 noundef %1, float* nocapture noundef readonly %2, float* nocapture noundef readonly %3, float* nocapture noundef %4) local_unnamed_addr #0 {
  %6 = call i32 @llvm.smax.i32(i32 %1, i32 0)
  %7 = sext i32 %1 to i64
  %8 = call i32 @llvm.smax.i32(i32 %0, i32 0)
  %9 = zext i32 %8 to i64
  %10 = zext i32 %6 to i64
  br label %11

11:                                               ; preds = %21, %5
  %12 = phi i64 [ %22, %21 ], [ 0, %5 ]
  %13 = icmp eq i64 %12, %9
  br i1 %13, label %17, label %14

14:                                               ; preds = %11
  %15 = getelementptr inbounds float, float* %2, i64 %12
  %16 = mul nsw i64 %12, %7
  br label %18

17:                                               ; preds = %11
  ret void

18:                                               ; preds = %14, %23
  %19 = phi i64 [ 0, %14 ], [ %31, %23 ]
  %20 = icmp eq i64 %19, %10
  br i1 %20, label %21, label %23

21:                                               ; preds = %18
  %22 = add nuw nsw i64 %12, 1
  br label %11, !llvm.loop !5

23:                                               ; preds = %18
  %24 = load float, float* %15, align 4, !tbaa !7
  %25 = getelementptr inbounds float, float* %3, i64 %19
  %26 = load float, float* %25, align 4, !tbaa !7
  %27 = add nsw i64 %19, %16
  %28 = getelementptr inbounds float, float* %4, i64 %27
  %29 = load float, float* %28, align 4, !tbaa !7
  %30 = tail call float @llvm.fmuladd.f32(float %24, float %26, float %29)
  store float %30, float* %28, align 4, !tbaa !7
  %31 = add nuw nsw i64 %19, 1
  br label %18, !llvm.loop !11
}

; Function Attrs: mustprogress nofree nosync nounwind readnone speculatable willreturn
declare float @llvm.fmuladd.f32(float, float, float) #1

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare i32 @llvm.smax.i32(i32, i32) #2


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
!8 = !{!"float", !9, i64 0}
!9 = !{!"omnipotent char", !10, i64 0}
!10 = !{!"Simple C/C++ TBAA"}
!11 = distinct !{!11, !6}
