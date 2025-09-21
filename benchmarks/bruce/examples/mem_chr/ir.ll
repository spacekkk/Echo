; ModuleID = 'examples/mem_chr//ref.c'
source_filename = "examples/mem_chr//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readonly uwtable
define dso_local i8* @mem_chr(i8* noundef readonly %0, i8 noundef signext %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = call i32 @llvm.smax.i32(i32 %2, i32 0)
  %5 = zext i32 %4 to i64
  br label %6

6:                                                ; preds = %18, %3
  %7 = phi i64 [ %20, %18 ], [ 0, %3 ]
  %8 = phi i8* [ %19, %18 ], [ null, %3 ]
  %9 = icmp eq i64 %7, %5
  br i1 %9, label %10, label %11

10:                                               ; preds = %6
  ret i8* %8

11:                                               ; preds = %6
  %12 = icmp eq i8* %8, null
  br i1 %12, label %13, label %18

13:                                               ; preds = %11
  %14 = getelementptr inbounds i8, i8* %0, i64 %7
  %15 = load i8, i8* %14, align 1, !tbaa !5
  %16 = icmp eq i8 %15, %1
  %17 = select i1 %16, i8* %14, i8* null
  br label %18

18:                                               ; preds = %13, %11
  %19 = phi i8* [ %8, %11 ], [ %17, %13 ]
  %20 = add nuw nsw i64 %7, 1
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
