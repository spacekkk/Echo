; ModuleID = 'examples/mirror_image//ref.c'
source_filename = "examples/mirror_image//ref.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: minsize nofree norecurse nosync nounwind optsize readonly uwtable
define dso_local zeroext i1 @mirror_image(i32* nocapture noundef readonly %0, i32* nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = call i32 @llvm.smax.i32(i32 %2, i32 0)
  %5 = zext i32 %4 to i64
  br label %6

6:                                                ; preds = %13, %3
  %7 = phi i64 [ %24, %13 ], [ 0, %3 ]
  %8 = phi i8 [ %23, %13 ], [ 1, %3 ]
  %9 = icmp eq i64 %7, %5
  br i1 %9, label %10, label %13

10:                                               ; preds = %6
  %11 = and i8 %8, 1
  %12 = icmp ne i8 %11, 0
  ret i1 %12

13:                                               ; preds = %6
  %14 = getelementptr inbounds i32, i32* %0, i64 %7
  %15 = load i32, i32* %14, align 4, !tbaa !5
  %16 = trunc i64 %7 to i32
  %17 = xor i32 %16, -1
  %18 = add i32 %17, %2
  %19 = sext i32 %18 to i64
  %20 = getelementptr inbounds i32, i32* %1, i64 %19
  %21 = load i32, i32* %20, align 4, !tbaa !5
  %22 = icmp eq i32 %15, %21
  %23 = select i1 %22, i8 %8, i8 0
  %24 = add nuw nsw i64 %7, 1
  br label %6, !llvm.loop !9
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
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
