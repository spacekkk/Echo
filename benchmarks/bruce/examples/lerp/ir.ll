; ModuleID = 'examples/lerp//ref.c'
source_filename = "examples/lerp//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree nosync nounwind optsize uwtable
define dso_local void @lerp(float* nocapture noundef writeonly %0, float* nocapture noundef readonly %1, float* nocapture noundef readonly %2, float noundef %3, i32 noundef %4) local_unnamed_addr #0 {
  %6 = fsub float 1.000000e+00, %3
  %7 = call i32 @llvm.smax.i32(i32 %4, i32 0)
  %8 = zext i32 %7 to i64
  br label %9

9:                                                ; preds = %13, %5
  %10 = phi i64 [ %21, %13 ], [ 0, %5 ]
  %11 = icmp eq i64 %10, %8
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  ret void

13:                                               ; preds = %9
  %14 = getelementptr inbounds float, float* %1, i64 %10
  %15 = load float, float* %14, align 4, !tbaa !5
  %16 = getelementptr inbounds float, float* %2, i64 %10
  %17 = load float, float* %16, align 4, !tbaa !5
  %18 = fmul float %6, %17
  %19 = tail call float @llvm.fmuladd.f32(float %3, float %15, float %18)
  %20 = getelementptr inbounds float, float* %0, i64 %10
  store float %19, float* %20, align 4, !tbaa !5
  %21 = add nuw nsw i64 %10, 1
  br label %9, !llvm.loop !9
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
!5 = !{!6, !6, i64 0}
!6 = !{!"float", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
