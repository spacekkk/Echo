; ModuleID = 'examples/str_spn//ref.c'
source_filename = "examples/str_spn//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readonly uwtable
define dso_local i32 @str_spn(i8* nocapture noundef readonly %0, i8* nocapture noundef readonly %1) local_unnamed_addr #0 {
  br label %3

3:                                                ; preds = %20, %2
  %4 = phi i32 [ 0, %2 ], [ %21, %20 ]
  %5 = phi i8* [ %0, %2 ], [ %22, %20 ]
  %6 = load i8, i8* %5, align 1, !tbaa !5
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %23, label %8

8:                                                ; preds = %3, %16
  %9 = phi i8 [ %18, %16 ], [ 0, %3 ]
  %10 = phi i8* [ %19, %16 ], [ %1, %3 ]
  %11 = load i8, i8* %10, align 1, !tbaa !5
  %12 = icmp eq i8 %11, 0
  br i1 %12, label %13, label %16

13:                                               ; preds = %8
  %14 = and i8 %9, 1
  %15 = icmp eq i8 %14, 0
  br i1 %15, label %23, label %20

16:                                               ; preds = %8
  %17 = icmp eq i8 %6, %11
  %18 = select i1 %17, i8 1, i8 %9
  %19 = getelementptr inbounds i8, i8* %10, i64 1
  br label %8, !llvm.loop !8

20:                                               ; preds = %13
  %21 = add nuw nsw i32 %4, 1
  %22 = getelementptr inbounds i8, i8* %5, i64 1
  br label %3, !llvm.loop !10

23:                                               ; preds = %3, %13
  ret i32 %4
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
!10 = distinct !{!10, !9}
