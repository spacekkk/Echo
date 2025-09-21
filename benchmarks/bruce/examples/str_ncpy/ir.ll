; ModuleID = 'examples/str_ncpy//ref.c'
source_filename = "examples/str_ncpy//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize uwtable
define dso_local void @str_ncpy(i8* nocapture noundef writeonly %0, i8* nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 {
  br label %4

4:                                                ; preds = %12, %3
  %5 = phi i8* [ %1, %3 ], [ %14, %12 ]
  %6 = phi i8* [ %0, %3 ], [ %15, %12 ]
  %7 = phi i32 [ 0, %3 ], [ %13, %12 ]
  %8 = load i8, i8* %5, align 1, !tbaa !5
  %9 = icmp ne i8 %8, 0
  %10 = icmp slt i32 %7, %2
  %11 = select i1 %9, i1 %10, i1 false
  br i1 %11, label %12, label %16

12:                                               ; preds = %4
  %13 = add nuw nsw i32 %7, 1
  %14 = getelementptr inbounds i8, i8* %5, i64 1
  %15 = getelementptr inbounds i8, i8* %6, i64 1
  store i8 %8, i8* %6, align 1, !tbaa !5
  br label %4, !llvm.loop !8

16:                                               ; preds = %4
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
