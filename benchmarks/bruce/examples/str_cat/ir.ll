; ModuleID = 'examples/str_cat//ref.c'
source_filename = "examples/str_cat//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize uwtable
define dso_local void @str_cat(i8* nocapture noundef %0, i8* nocapture noundef readonly %1) local_unnamed_addr #0 {
  br label %3

3:                                                ; preds = %3, %2
  %4 = phi i8* [ %0, %2 ], [ %7, %3 ]
  %5 = load i8, i8* %4, align 1, !tbaa !5
  %6 = icmp eq i8 %5, 0
  %7 = getelementptr inbounds i8, i8* %4, i64 1
  br i1 %6, label %8, label %3, !llvm.loop !8

8:                                                ; preds = %3
  %9 = load i8, i8* %1, align 1, !tbaa !5
  br label %10

10:                                               ; preds = %8, %10
  %11 = phi i8 [ %16, %10 ], [ %9, %8 ]
  %12 = phi i8* [ %15, %10 ], [ %4, %8 ]
  %13 = phi i8* [ %14, %10 ], [ %1, %8 ]
  %14 = getelementptr inbounds i8, i8* %13, i64 1
  %15 = getelementptr inbounds i8, i8* %12, i64 1
  store i8 %11, i8* %12, align 1, !tbaa !5
  %16 = load i8, i8* %14, align 1, !tbaa !5
  %17 = icmp eq i8 %16, 0
  br i1 %17, label %18, label %10, !llvm.loop !10

18:                                               ; preds = %10
  ret void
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
