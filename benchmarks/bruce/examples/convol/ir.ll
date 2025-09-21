; ModuleID = 'examples/convol//ref.c'
source_filename = "examples/convol//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree nosync nounwind optsize uwtable
define dso_local void @convol(i32 noundef %0, i32 noundef %1, float* nocapture noundef readonly %2, float* nocapture noundef readonly %3, float* nocapture noundef writeonly %4) local_unnamed_addr #0 {
  %6 = call i32 @llvm.smax.i32(i32 %1, i32 0)
  %7 = call i32 @llvm.smax.i32(i32 %0, i32 0)
  %8 = zext i32 %7 to i64
  %9 = zext i32 %6 to i64
  br label %10

10:                                               ; preds = %18, %5
  %11 = phi i64 [ %20, %18 ], [ 0, %5 ]
  %12 = icmp eq i64 %11, %8
  br i1 %12, label %13, label %14

13:                                               ; preds = %10
  ret void

14:                                               ; preds = %10, %29
  %15 = phi i64 [ %35, %29 ], [ 0, %10 ]
  %16 = phi float [ %34, %29 ], [ 0.000000e+00, %10 ]
  %17 = icmp eq i64 %15, %9
  br i1 %17, label %18, label %21

18:                                               ; preds = %14
  %19 = getelementptr inbounds float, float* %4, i64 %11
  store float %16, float* %19, align 4, !tbaa !5
  %20 = add nuw nsw i64 %11, 1
  br label %10, !llvm.loop !9

21:                                               ; preds = %14
  %22 = sub nsw i64 %11, %15
  %23 = icmp slt i64 %22, 0
  br i1 %23, label %29, label %24

24:                                               ; preds = %21
  %25 = and i64 %22, 4294967295
  %26 = getelementptr inbounds float, float* %2, i64 %25
  %27 = load float, float* %26, align 4, !tbaa !5
  %28 = fpext float %27 to double
  br label %29

29:                                               ; preds = %21, %24
  %30 = phi double [ %28, %24 ], [ 0.000000e+00, %21 ]
  %31 = fptrunc double %30 to float
  %32 = getelementptr inbounds float, float* %3, i64 %15
  %33 = load float, float* %32, align 4, !tbaa !5
  %34 = tail call float @llvm.fmuladd.f32(float %31, float %33, float %16)
  %35 = add nuw nsw i64 %15, 1
  br label %14, !llvm.loop !11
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
!11 = distinct !{!11, !10}
