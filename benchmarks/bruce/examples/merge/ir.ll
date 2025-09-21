; ModuleID = 'examples/merge//ref.c'
source_filename = "examples/merge//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize uwtable
define dso_local void @merge(i32* nocapture noundef readonly %0, i32* nocapture noundef readonly %1, i32* nocapture noundef writeonly %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 {
  %6 = add i32 %4, %3
  %7 = call i32 @llvm.smax.i32(i32 %6, i32 0)
  %8 = zext i32 %7 to i64
  br label %9

9:                                                ; preds = %41, %5
  %10 = phi i64 [ %46, %41 ], [ 0, %5 ]
  %11 = phi i32 [ %43, %41 ], [ 0, %5 ]
  %12 = phi i32 [ %44, %41 ], [ 0, %5 ]
  %13 = icmp eq i64 %10, %8
  br i1 %13, label %47, label %14

14:                                               ; preds = %9
  %15 = icmp slt i32 %11, %3
  %16 = icmp slt i32 %12, %4
  %17 = select i1 %15, i1 %16, i1 false
  br i1 %17, label %18, label %30

18:                                               ; preds = %14
  %19 = sext i32 %11 to i64
  %20 = getelementptr inbounds i32, i32* %0, i64 %19
  %21 = load i32, i32* %20, align 4, !tbaa !5
  %22 = sext i32 %12 to i64
  %23 = getelementptr inbounds i32, i32* %1, i64 %22
  %24 = load i32, i32* %23, align 4, !tbaa !5
  %25 = icmp slt i32 %21, %24
  br i1 %25, label %26, label %28

26:                                               ; preds = %18
  %27 = add nsw i32 %11, 1
  br label %41

28:                                               ; preds = %18
  %29 = add nsw i32 %12, 1
  br label %41

30:                                               ; preds = %14
  br i1 %15, label %31, label %36

31:                                               ; preds = %30
  %32 = add nsw i32 %11, 1
  %33 = sext i32 %11 to i64
  %34 = getelementptr inbounds i32, i32* %0, i64 %33
  %35 = load i32, i32* %34, align 4, !tbaa !5
  br label %41

36:                                               ; preds = %30
  %37 = add nsw i32 %12, 1
  %38 = sext i32 %12 to i64
  %39 = getelementptr inbounds i32, i32* %1, i64 %38
  %40 = load i32, i32* %39, align 4, !tbaa !5
  br label %41

41:                                               ; preds = %31, %36, %26, %28
  %42 = phi i32 [ %35, %31 ], [ %40, %36 ], [ %21, %26 ], [ %24, %28 ]
  %43 = phi i32 [ %32, %31 ], [ %11, %36 ], [ %27, %26 ], [ %11, %28 ]
  %44 = phi i32 [ %12, %31 ], [ %37, %36 ], [ %12, %26 ], [ %29, %28 ]
  %45 = getelementptr inbounds i32, i32* %2, i64 %10
  store i32 %42, i32* %45, align 4, !tbaa !5
  %46 = add nuw nsw i64 %10, 1
  br label %9, !llvm.loop !9

47:                                               ; preds = %9
  ret void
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
