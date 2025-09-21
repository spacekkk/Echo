; ModuleID = 'examples/matmul//ref.c'
source_filename = "examples/matmul//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize uwtable
define dso_local void @matmul(i32* nocapture noundef readonly %0, i32* nocapture noundef readonly %1, i32* nocapture noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 {
  %7 = sext i32 %5 to i64
  %8 = call i32 @llvm.smax.i32(i32 %4, i32 0)
  %9 = call i32 @llvm.smax.i32(i32 %5, i32 0)
  %10 = sext i32 %4 to i64
  %11 = call i32 @llvm.smax.i32(i32 %3, i32 0)
  %12 = zext i32 %11 to i64
  %13 = zext i32 %9 to i64
  %14 = zext i32 %8 to i64
  br label %15

15:                                               ; preds = %25, %6
  %16 = phi i64 [ %26, %25 ], [ 0, %6 ]
  %17 = icmp eq i64 %16, %12
  br i1 %17, label %21, label %18

18:                                               ; preds = %15
  %19 = mul nsw i64 %16, %7
  %20 = mul nsw i64 %16, %10
  br label %22

21:                                               ; preds = %15
  ret void

22:                                               ; preds = %18, %34
  %23 = phi i64 [ 0, %18 ], [ %35, %34 ]
  %24 = icmp eq i64 %23, %13
  br i1 %24, label %25, label %27

25:                                               ; preds = %22
  %26 = add nuw nsw i64 %16, 1
  br label %15, !llvm.loop !5

27:                                               ; preds = %22
  %28 = add nsw i64 %23, %19
  %29 = getelementptr inbounds i32, i32* %2, i64 %28
  store i32 0, i32* %29, align 4, !tbaa !7
  br label %30

30:                                               ; preds = %36, %27
  %31 = phi i32 [ %45, %36 ], [ 0, %27 ]
  %32 = phi i64 [ %46, %36 ], [ 0, %27 ]
  %33 = icmp eq i64 %32, %14
  br i1 %33, label %34, label %36

34:                                               ; preds = %30
  %35 = add nuw nsw i64 %23, 1
  br label %22, !llvm.loop !11

36:                                               ; preds = %30
  %37 = add nsw i64 %32, %20
  %38 = getelementptr inbounds i32, i32* %0, i64 %37
  %39 = load i32, i32* %38, align 4, !tbaa !7
  %40 = mul nsw i64 %32, %7
  %41 = add nsw i64 %40, %23
  %42 = getelementptr inbounds i32, i32* %1, i64 %41
  %43 = load i32, i32* %42, align 4, !tbaa !7
  %44 = mul nsw i32 %43, %39
  %45 = add nsw i32 %31, %44
  store i32 %45, i32* %29, align 4, !tbaa !7
  %46 = add nuw nsw i64 %32, 1
  br label %30, !llvm.loop !12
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
!12 = distinct !{!12, !6}
