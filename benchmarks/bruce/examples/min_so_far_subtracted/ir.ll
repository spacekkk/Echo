; ModuleID = 'examples/min_so_far_subtracted//ref.c'
source_filename = "examples/min_so_far_subtracted//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize uwtable
define dso_local void @min_so_far_subtracted(i32* nocapture noundef readnone %0, i32* nocapture noundef readonly %1, i32* nocapture noundef writeonly %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = zext i32 %3 to i64
  %6 = alloca i32, i64 %5, align 16
  %7 = call i32 @llvm.smax.i32(i32 %3, i32 0)
  %8 = zext i32 %7 to i64
  br label %9

9:                                                ; preds = %14, %4
  %10 = phi i64 [ %16, %14 ], [ 0, %4 ]
  %11 = icmp eq i64 %10, %8
  br i1 %11, label %12, label %14

12:                                               ; preds = %9
  %13 = alloca i32, i64 %5, align 16
  br label %17

14:                                               ; preds = %9
  %15 = getelementptr inbounds i32, i32* %6, i64 %10
  store i32 1, i32* %15, align 4, !tbaa !5
  %16 = add nuw nsw i64 %10, 1
  br label %9, !llvm.loop !9

17:                                               ; preds = %20, %12
  %18 = phi i64 [ %28, %20 ], [ 0, %12 ]
  %19 = icmp eq i64 %18, %8
  br i1 %19, label %29, label %20

20:                                               ; preds = %17
  %21 = getelementptr inbounds i32, i32* %6, i64 %18
  %22 = load i32, i32* %21, align 4, !tbaa !5
  %23 = getelementptr inbounds i32, i32* %1, i64 %18
  %24 = load i32, i32* %23, align 4, !tbaa !5
  %25 = icmp sgt i32 %22, %24
  %26 = select i1 %25, i32 %22, i32 %24
  %27 = getelementptr inbounds i32, i32* %13, i64 %18
  store i32 %26, i32* %27, align 4, !tbaa !5
  %28 = add nuw nsw i64 %18, 1
  br label %17, !llvm.loop !11

29:                                               ; preds = %17, %33
  %30 = phi i64 [ %40, %33 ], [ 0, %17 ]
  %31 = icmp eq i64 %30, %8
  br i1 %31, label %32, label %33

32:                                               ; preds = %29
  ret void

33:                                               ; preds = %29
  %34 = getelementptr inbounds i32, i32* %6, i64 %30
  %35 = load i32, i32* %34, align 4, !tbaa !5
  %36 = getelementptr inbounds i32, i32* %13, i64 %30
  %37 = load i32, i32* %36, align 4, !tbaa !5
  %38 = sub nsw i32 %35, %37
  %39 = getelementptr inbounds i32, i32* %2, i64 %30
  store i32 %38, i32* %39, align 4, !tbaa !5
  %40 = add nuw nsw i64 %30, 1
  br label %29, !llvm.loop !12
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
!12 = distinct !{!12, !10}
