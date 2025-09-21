; ModuleID = 'examples/mem_cmp//ref.c'
source_filename = "examples/mem_cmp//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readonly uwtable
define dso_local i32 @mem_cmp(i8* nocapture noundef readonly %0, i8* nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = call i32 @llvm.smax.i32(i32 %2, i32 0)
  %5 = zext i32 %4 to i64
  br label %6

6:                                                ; preds = %25, %3
  %7 = phi i64 [ %27, %25 ], [ 0, %3 ]
  %8 = phi i32 [ %26, %25 ], [ 0, %3 ]
  %9 = icmp eq i64 %7, %5
  br i1 %9, label %10, label %15

10:                                               ; preds = %6
  %11 = icmp ne i32 %8, 0
  %12 = sext i1 %11 to i32
  %13 = icmp slt i32 %8, 1
  %14 = select i1 %13, i32 %12, i32 1
  ret i32 %14

15:                                               ; preds = %6
  %16 = icmp eq i32 %8, 0
  br i1 %16, label %17, label %25

17:                                               ; preds = %15
  %18 = getelementptr inbounds i8, i8* %0, i64 %7
  %19 = load i8, i8* %18, align 1, !tbaa !5
  %20 = sext i8 %19 to i32
  %21 = getelementptr inbounds i8, i8* %1, i64 %7
  %22 = load i8, i8* %21, align 1, !tbaa !5
  %23 = sext i8 %22 to i32
  %24 = sub nsw i32 %20, %23
  br label %25

25:                                               ; preds = %15, %17
  %26 = phi i32 [ %24, %17 ], [ %8, %15 ]
  %27 = add nuw nsw i64 %7, 1
  br label %6, !llvm.loop !8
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
!6 = !{!"omnipotent char", !7, i64 0}
!7 = !{!"Simple C/C++ TBAA"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
