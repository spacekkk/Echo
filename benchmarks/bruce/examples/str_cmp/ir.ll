; ModuleID = 'examples/str_cmp//ref.c'
source_filename = "examples/str_cmp//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readonly uwtable
define dso_local i32 @str_cmp(i8* nocapture noundef readonly %0, i8* nocapture noundef readonly %1) local_unnamed_addr #0 {
  br label %3

3:                                                ; preds = %13, %2
  %4 = phi i8* [ %0, %2 ], [ %18, %13 ]
  %5 = phi i8* [ %1, %2 ], [ %19, %13 ]
  %6 = phi i32 [ 0, %2 ], [ %17, %13 ]
  %7 = load i8, i8* %4, align 1, !tbaa !5
  %8 = sext i8 %7 to i32
  %9 = icmp eq i8 %7, 0
  br i1 %9, label %20, label %10

10:                                               ; preds = %3
  %11 = load i8, i8* %5, align 1, !tbaa !5
  %12 = icmp eq i8 %11, 0
  br i1 %12, label %20, label %13

13:                                               ; preds = %10
  %14 = sext i8 %11 to i32
  %15 = icmp eq i32 %6, 0
  %16 = sub nsw i32 %8, %14
  %17 = select i1 %15, i32 %16, i32 %6
  %18 = getelementptr inbounds i8, i8* %4, i64 1
  %19 = getelementptr inbounds i8, i8* %5, i64 1
  br label %3, !llvm.loop !8

20:                                               ; preds = %3, %10
  %21 = icmp ne i32 %6, 0
  %22 = sext i1 %21 to i32
  %23 = icmp slt i32 %6, 1
  %24 = select i1 %23, i32 %22, i32 1
  ret i32 %24
}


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
