; ModuleID = 'examples/str_cspn//ref.c'
source_filename = "examples/str_cspn//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readonly uwtable
define dso_local i32 @str_cspn(i8* nocapture noundef readonly %0, i8* nocapture noundef readonly %1) local_unnamed_addr #0 {
  br label %3

3:                                                ; preds = %15, %2
  %4 = phi i32 [ 0, %2 ], [ %16, %15 ]
  %5 = phi i8* [ %0, %2 ], [ %17, %15 ]
  %6 = load i8, i8* %5, align 1, !tbaa !5
  %7 = icmp eq i8 %6, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %3, %12
  %9 = phi i8* [ %14, %12 ], [ %1, %3 ]
  %10 = load i8, i8* %9, align 1, !tbaa !5
  %11 = icmp eq i8 %10, 0
  br i1 %11, label %15, label %12

12:                                               ; preds = %8
  %13 = icmp eq i8 %6, %10
  %14 = getelementptr inbounds i8, i8* %9, i64 1
  br i1 %13, label %18, label %8, !llvm.loop !8

15:                                               ; preds = %8
  %16 = add nuw nsw i32 %4, 1
  %17 = getelementptr inbounds i8, i8* %5, i64 1
  br label %3, !llvm.loop !10

18:                                               ; preds = %3, %12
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
