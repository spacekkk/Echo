; ModuleID = 'examples/str_ncat//ref.c'
source_filename = "examples/str_ncat//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize uwtable
define dso_local void @str_ncat(i8* nocapture noundef %0, i8* nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 {
  br label %4

4:                                                ; preds = %4, %3
  %5 = phi i8* [ %0, %3 ], [ %8, %4 ]
  %6 = load i8, i8* %5, align 1, !tbaa !5
  %7 = icmp eq i8 %6, 0
  %8 = getelementptr inbounds i8, i8* %5, i64 1
  br i1 %7, label %9, label %4, !llvm.loop !8

9:                                                ; preds = %4
  %10 = load i8, i8* %1, align 1, !tbaa !5
  br label %11

11:                                               ; preds = %9, %11
  %12 = phi i8 [ %17, %11 ], [ %10, %9 ]
  %13 = phi i8* [ %16, %11 ], [ %1, %9 ]
  %14 = phi i8* [ %19, %11 ], [ %5, %9 ]
  %15 = phi i32 [ %20, %11 ], [ 0, %9 ]
  %16 = getelementptr inbounds i8, i8* %13, i64 1
  store i8 %12, i8* %14, align 1, !tbaa !5
  %17 = load i8, i8* %16, align 1, !tbaa !5
  %18 = icmp ne i8 %17, 0
  %19 = getelementptr inbounds i8, i8* %14, i64 1
  %20 = add nuw nsw i32 %15, 1
  %21 = icmp slt i32 %20, %2
  %22 = select i1 %18, i1 %21, i1 false
  br i1 %22, label %11, label %23, !llvm.loop !10

23:                                               ; preds = %11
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
