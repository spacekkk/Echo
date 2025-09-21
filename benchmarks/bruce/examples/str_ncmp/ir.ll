; ModuleID = 'examples/str_ncmp//ref.c'
source_filename = "examples/str_ncmp//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readonly uwtable
define dso_local i32 @str_ncmp(i8* nocapture noundef readonly %0, i8* nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 {
  br label %4

4:                                                ; preds = %17, %3
  %5 = phi i8* [ %1, %3 ], [ %24, %17 ]
  %6 = phi i8* [ %0, %3 ], [ %23, %17 ]
  %7 = phi i32 [ 0, %3 ], [ %22, %17 ]
  %8 = phi i32 [ 0, %3 ], [ %19, %17 ]
  %9 = load i8, i8* %6, align 1, !tbaa !5
  %10 = sext i8 %9 to i32
  %11 = icmp eq i8 %9, 0
  br i1 %11, label %25, label %12

12:                                               ; preds = %4
  %13 = load i8, i8* %5, align 1, !tbaa !5
  %14 = icmp ne i8 %13, 0
  %15 = icmp slt i32 %8, %2
  %16 = select i1 %14, i1 %15, i1 false
  br i1 %16, label %17, label %25

17:                                               ; preds = %12
  %18 = sext i8 %13 to i32
  %19 = add nuw nsw i32 %8, 1
  %20 = icmp eq i32 %7, 0
  %21 = sub nsw i32 %10, %18
  %22 = select i1 %20, i32 %21, i32 %7
  %23 = getelementptr inbounds i8, i8* %6, i64 1
  %24 = getelementptr inbounds i8, i8* %5, i64 1
  br label %4, !llvm.loop !8

25:                                               ; preds = %4, %12
  %26 = icmp ne i32 %7, 0
  %27 = sext i1 %26 to i32
  %28 = icmp slt i32 %7, 1
  %29 = select i1 %28, i32 %27, i32 1
  ret i32 %29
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
